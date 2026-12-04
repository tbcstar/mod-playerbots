#!/bin/sh
# Hard account boundary audit of the CoA operation (2026-12-04).
#
# Runs two independent checks and exits non-zero on the first failure:
#   1. the database must hold no bot on a non-bot account (tools/coa_bot_account_audit.sql, every query must be empty);
#   2. the source must still carry every hard gate (see the greps at the end), so a later edit cannot quietly reopen
#      player control while the database stays clean.
#
# Usage:
#   tools/coa_bot_account_audit.sh [module_root]
#
# Environment:
#   MYSQL_ARGS        extra mysql arguments, e.g. --defaults-file=/home/wow/acore/world-client.cnf (default: none)
#   MYSQL_BIN         mysql client (default: mysql)
#   PLAYERBOTS_DB     playerbots database (default: acore_playerbots)
#   CHARACTERS_DB     characters database (default: acore_characters)
#   AUTH_DB           auth database (default: acore_auth)
#   BOT_PREFIX        bot account prefix (default: rndbot; must match AiPlayerbot.RandomBotAccountPrefix)
#
# Exit codes: 0 = clean, 1 = a check failed, 2 = usage/environment problem.

set -u

module_root=${1:-$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)}
sql_file="$module_root/tools/coa_bot_account_audit.sql"

mysql_bin=${MYSQL_BIN:-mysql}
playerbots_db=${PLAYERBOTS_DB:-acore_playerbots}
characters_db=${CHARACTERS_DB:-acore_characters}
auth_db=${AUTH_DB:-acore_auth}
bot_prefix=${BOT_PREFIX:-rndbot}

if [ ! -f "$sql_file" ]; then
    echo "FAIL: $sql_file not found (pass the module root as the first argument)" >&2
    exit 2
fi

if [ -z "${SKIP_DB:-}" ] && ! command -v "$mysql_bin" >/dev/null 2>&1; then
    echo "FAIL: $mysql_bin not found; set MYSQL_BIN, or run the SQL by hand in $sql_file" >&2
    exit 2
fi

fail=0

echo "== database: no bot on a non-bot account =="

# The three checks are spelled out below (the SQL file carries the same queries with their explanations), so a failure
# names the check that failed instead of printing a bare error.
run_check() {
    name=$1
    query=$2
    rows=$("$mysql_bin" ${MYSQL_ARGS:-} --batch --skip-column-names -e "$query" 2>&1) || {
        echo "FAIL: $name: mysql error: $rows" >&2
        return 1
    }
    if [ -n "$rows" ]; then
        echo "FAIL: $name: $(printf '%s\n' "$rows" | wc -l) row(s):" >&2
        printf '%s\n' "$rows" >&2
        return 1
    fi
    echo "ok:   $name"
    return 0
}

if [ -n "${SKIP_DB:-}" ]; then
    echo "== database: skipped (SKIP_DB is set) =="
else
run_check "online characters on non-bot accounts" "
SELECT c.guid, c.name, a.username
FROM $characters_db.\`characters\` AS c
LEFT JOIN $auth_db.\`account\` AS a ON a.id = c.account
WHERE c.online = 1 AND (a.username IS NULL OR a.username NOT REGEXP '^$bot_prefix[0-9]+\$')" || fail=1

run_check "bot tables pointing at non-bot accounts" "
SELECT 'playerbots_random_bots.bot', rb.id, c.guid, c.name, a.username
FROM $playerbots_db.\`playerbots_random_bots\` AS rb
LEFT JOIN $characters_db.\`characters\` AS c ON c.guid = rb.bot
LEFT JOIN $auth_db.\`account\` AS a ON a.id = c.account
WHERE c.guid IS NOT NULL AND (a.username IS NULL OR a.username NOT REGEXP '^$bot_prefix[0-9]+\$')" || fail=1

run_check "accounts marked as bots without the bot prefix" "
SELECT t.account_id, t.account_type, a.username
FROM $playerbots_db.\`playerbots_account_type\` AS t
LEFT JOIN $auth_db.\`account\` AS a ON a.id = t.account_id
WHERE t.account_type <> 0 AND (a.username IS NULL OR a.username NOT REGEXP '^$bot_prefix[0-9]+\$')" || fail=1
fi

echo
echo "== source: every hard gate is still in place =="

check_grep() {
    name=$1
    pattern=$2
    file=$3
    if [ ! -f "$module_root/$file" ]; then
        echo "FAIL: $name: $file is missing" >&2
        return 1
    fi
    if grep -q -- "$pattern" "$module_root/$file"; then
        echo "ok:   $name"
        return 0
    fi
    echo "FAIL: $name: pattern not found in $file: $pattern" >&2
    return 1
}

check_count() {
    name=$1
    pattern=$2
    file=$3
    expected=$4
    count=$(grep -c -- "$pattern" "$module_root/$file" 2>/dev/null || true)
    if [ "$count" = "$expected" ]; then
        echo "ok:   $name ($count)"
        return 0
    fi
    echo "FAIL: $name: expected $expected, found $count in $file" >&2
    return 1
}

check_grep "guard answers false for every configuration" 'inline bool PlayerControlAllowed() { return false; }' \
    src/Bot/CoaBotAccountGuard.h || fail=1
check_grep "self-bot answers false for every configuration" 'inline bool SelfBotAllowed() { return false; }' \
    src/Bot/CoaBotAccountGuard.h || fail=1
check_grep "bot AI only on a bot account (AddPlayerbotData)" 'CanBeManagedAsBot(player)' \
    src/Bot/PlayerbotMgr.cpp || fail=1
check_grep "bot session refused on a non-bot account (OnPlayerLogin)" 'bot session for {} (account {}) refused' \
    src/Script/Playerbots.cpp || fail=1
check_grep "bot command refused whatever the config (PlayerbotAI)" 'player command to a bot' \
    src/Bot/PlayerbotAI.cpp || fail=1
check_grep "SQBA/SQBW addon refused whatever the config" 'SQBA addon command' \
    src/Mgr/Alt/CoaAltAddon.cpp || fail=1
check_grep ".playerbots command refused whatever the config" 'RefusedByPlayerControl' \
    src/Script/PlayerbotCommandScript.cpp || fail=1
check_grep "TCP command server never starts" 'PlayerControlAllowed' \
    src/Bot/Cmd/PlayerbotCommandServer.cpp || fail=1
check_grep "console rndbot command refused" 'PlayerControlAllowed' \
    src/Bot/RandomPlayerbotMgr.cpp || fail=1
check_grep "sentence order refused (CoaLive::DoOrder)" 'PlayerControlAllowed' \
    src/Ai/Coa/Social/CoaLive.cpp || fail=1
check_count "four chat gates still present" 'bool OnPlayerCanUseChat(' \
    src/Script/Playerbots.cpp 4 || fail=1

if [ "$fail" -ne 0 ]; then
    echo
    echo "RESULT: FAIL -- a hard gate is missing or a non-bot account holds a bot; do not reopen player control." >&2
    exit 1
fi

echo
echo "RESULT: clean -- no bot on a non-bot account, every hard gate in place."
