/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#ifndef _PLAYERBOT_COA_BOT_ACCOUNT_GUARD_H
#define _PLAYERBOT_COA_BOT_ACCOUNT_GUARD_H

#include "AccountMgr.h"
#include "Config.h"
#include "Log.h"
#include "Player.h"
#include "WorldSession.h"

#include <cctype>
#include <ctime>
#include <mutex>
#include <string>
#include <unordered_map>

// Hard account boundary of the CoA operation (2026-12-04).
//
// Only accounts this module creates itself may hold a bot: RandomPlayerbotFactory::CreateAccount writes
// <AiPlayerbot.RandomBotAccountPrefix><number> ("rndbot0", "rndbot17", ...), so a bot account is a
// prefix followed by digits and nothing else. Player accounts never become bots, and no configuration
// value may open the player control gates again: PlayerControlAllowed() and SelfBotAllowed() answer false
// for every configuration, so a configuration can only ever make the server stricter, never looser.
namespace CoaBotAccountGuard
{
    // "AiPlayerbot.RandomBotAccountPrefix"; RandomPlayerbotFactory falls back to "rndbot" too.
    inline std::string Prefix()
    {
        std::string configured =
            sConfigMgr->GetOption<std::string>("AiPlayerbot.RandomBotAccountPrefix", "rndbot", false);
        if (configured.empty())
            configured = "rndbot";
        return configured;
    }

    // True only for the accounts RandomPlayerbotFactory creates: prefix, then digits. The prefix compare ignores
    // case: a realm whose accounts were created before this rule names them RNDBOT0, RNDBOT1, ... while the prefix
    // is configured in lower case, and a bot whose account is not recognised loses its AI and stands still.
    inline bool IsBotAccountName(std::string const& accountName)
    {
        std::string const prefix = Prefix();
        if (accountName.size() <= prefix.size())
            return false;
        for (std::size_t i = 0; i < prefix.size(); ++i)
            if (std::tolower(static_cast<unsigned char>(accountName[i])) !=
                std::tolower(static_cast<unsigned char>(prefix[i])))
                return false;

        for (std::size_t i = prefix.size(); i < accountName.size(); ++i)
            if (!std::isdigit(static_cast<unsigned char>(accountName[i])))
                return false;

        return true;
    }

    inline std::string AccountNameOf(uint32 accountId)
    {
        std::string name;
        if (!accountId || !AccountMgr::GetName(accountId, name))
            return {};

        return name;
    }

    inline bool IsBotAccount(uint32 accountId) { return IsBotAccountName(AccountNameOf(accountId)); }

    inline uint32 AccountIdOf(Player* player)
    {
        if (!player || !player->GetSession())
            return 0;

        return player->GetSession()->GetAccountId();
    }

    // A player (any session) can be handed to the bot AI only when its account is a bot account.
    inline bool CanBeManagedAsBot(Player* player) { return IsBotAccount(AccountIdOf(player)); }

    // Hard operating rules: always false, whatever AiPlayerbot.PlayerControl / AiPlayerbot.SelfBotLevel say.
    inline bool PlayerControlAllowed() { return false; }
    inline bool SelfBotAllowed() { return false; }

    // One warning per (entry point, actor) every 60 s: a hostile client cannot flood the log.
    inline void Refuse(char const* entry, Player* actor)
    {
        std::string const who = actor ? actor->GetName() : std::string("<console>");
        std::string const key = std::string(entry) + "|" + who;

        static std::mutex mutex;
        static std::unordered_map<std::string, std::time_t> lastRefusal;

        std::time_t const now = std::time(nullptr);
        {
            std::lock_guard<std::mutex> guard(mutex);
            auto const found = lastRefusal.find(key);
            if (found != lastRefusal.end() && now - found->second < 60)
                return;

            lastRefusal[key] = now;
        }

        LOG_WARN("playerbots", "CoA: {} refused for {} (account {} is not a bot account, or controlling bots is off)",
                 entry, who, AccountIdOf(actor));
    }
}

#endif
