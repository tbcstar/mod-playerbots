-- Hard account boundary audit of the CoA operation (2026-12-04).
--
-- The module may only ever run a bot on an account it created itself: "AiPlayerbot.RandomBotAccountPrefix" followed by
-- digits ("rndbot0", "rndbot17", ...). A player character is never a bot. Every check below must return zero rows;
-- a row is a real violation to investigate, not something to delete blindly.
--
-- Replace @PB_DB@, @CHAR_DB@, @AUTH_DB@ and @PREFIX@ before running, or use tools/coa_bot_account_audit.sh which does
-- it for you. `... < database` runs each statement in order; the script stops at the first non-empty result.

-- 1. A character online on an account that is not a bot account (expect 0 rows).
SELECT c.guid, c.name, a.username AS account
FROM @CHAR_DB@.`characters` AS c
LEFT JOIN @AUTH_DB@.`account` AS a ON a.id = c.account
WHERE c.online = 1
  AND (a.username IS NULL OR a.username NOT REGEXP '^@PREFIX@[0-9]+$');

-- 2. A bot table pointing at the character of an account that is not a bot account (expect 0 rows).
SELECT 'playerbots_random_bots.bot' AS where_found, rb.id AS row_id, c.guid, c.name, a.username AS account
FROM @PB_DB@.`playerbots_random_bots` AS rb
LEFT JOIN @CHAR_DB@.`characters` AS c ON c.guid = rb.bot
LEFT JOIN @AUTH_DB@.`account` AS a ON a.id = c.account
WHERE c.guid IS NOT NULL
  AND (a.username IS NULL OR a.username NOT REGEXP '^@PREFIX@[0-9]+$');

-- 3. An account marked as a bot account (type 1 = RNDbot, 2 = AddClass) without the bot prefix (expect 0 rows).
SELECT t.account_id, t.account_type, a.username AS account
FROM @PB_DB@.`playerbots_account_type` AS t
LEFT JOIN @AUTH_DB@.`account` AS a ON a.id = t.account_id
WHERE t.account_type <> 0
  AND (a.username IS NULL OR a.username NOT REGEXP '^@PREFIX@[0-9]+$');

-- 4. A bot reservation held by a character of a non-bot account: the Life systems keep it in memory only, so this
--    check is what the server logs report ("CoA: refusing to reserve character N ..."), not a table. See the runtime
--    log instead:  grep "refusing to reserve character" worldserver.log
