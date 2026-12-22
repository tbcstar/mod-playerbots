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

// Account boundary of the CoA operation (2026-12-04), with the host gate of 2026-12-22.
//
// Only accounts this module creates itself may hold a bot: RandomPlayerbotFactory::CreateAccount writes
// <AiPlayerbot.RandomBotAccountPrefix><number> ("rndbot0", "rndbot17", ...), so a bot account is a
// prefix followed by digits and nothing else. Player accounts never become bots.
//
// AiPlayerbot.CoaHostBotControl = 0 (the default) keeps the hard rule of 2026-12-04: no configuration
// value opens the console, command-server or sentence-order gates there, so a configuration can only ever
// make the server stricter, never looser. Set to 1, it reopens them on purpose, for an operator who wants
// the GM chat, the console and SOAP to command bots as well: PlayerControlAllowed() then answers true and
// sPlayerbotAIConfig.playerControl follows. SelfBotAllowed() still answers false.
//
// The addon exception stays: AiPlayerbot.CoaPlayerAddonControl lets a real player command its own bots, or
// the bots of its group, through the SquidBots Lite addon whispers and the group "WHO?" — see
// PlayerAddonControlAllowed().
//
// This is the only copy of the rule. mod-playerbots-immersion used to keep a second header of the same name
// that compared the prefix case-sensitively: the bot accounts in the field are RNDBOT0, RNDBOT1, ... while
// the prefix is configured as "rndbot", so every one of them was refused as "not a bot account" and the
// Life systems reported no residents. It now includes this header and passes its own prefix to
// IsBotAccountName(name, prefix). Do not add another copy: two headers of one name drift, and the boundary
// is only as tight as the loosest one.
//
// The name test proves the account shape only, so a player account and every character on it stay outside:
// the callers keep ::IsRealPlayer(), HasGameClientMaster() and the account-id range checks. Never relax
// this to "any account" or to a bare prefix without digits.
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

    // True only for the accounts RandomPlayerbotFactory creates: the given prefix, then digits. The prefix compare
    // ignores case, because the accounts in the field are spelled RNDBOT0, RNDBOT1, ... while the prefix is
    // configured in lower case, and a bot whose account is not recognised loses its AI and stands still. An empty
    // prefix matches nothing.
    inline bool IsBotAccountName(std::string const& accountName, std::string const& prefix)
    {
        if (prefix.empty() || accountName.size() <= prefix.size())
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

    inline bool IsBotAccountName(std::string const& accountName)
    {
        return IsBotAccountName(accountName, Prefix());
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

    // AiPlayerbot.CoaHostBotControl: the host gate (players, GM chat, console, SOAP, command server).
    inline bool PlayerControlAllowed()
    {
        return sConfigMgr->GetOption<bool>("AiPlayerbot.CoaHostBotControl", false);
    }
    inline bool SelfBotAllowed() { return false; }

    // AiPlayerbot.CoaPlayerAddonControl: the SquidBots Lite addon protocol (SQBA whispers, the group "WHO?")
    // may reach a real player's own bots, or the bots of its group, when the operation turns this on. Everything
    // else stays closed unless AiPlayerbot.CoaHostBotControl opens the host gate.
    inline bool PlayerAddonControlAllowed()
    {
        return sConfigMgr->GetOption<bool>("AiPlayerbot.CoaPlayerAddonControl", false);
    }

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
