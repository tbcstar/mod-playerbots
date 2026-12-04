/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "CoaStartingAreas.h"
#include "CoaCityLifeBridge.h"
#include "CoaWorldBots.h"
#include "Config.h"
#include "MapMgr.h"
#include "MotionMaster.h"
#include "Player.h"
#include "PlayerbotAI.h"
#include "Playerbots.h"
#include "RandomBotLevelMgr.h"
#include "RandomPlayerbotMgr.h"
#include "ScriptMgr.h"
#include "StringFormat.h"
#include "Timer.h"

#include <algorithm>
#include <atomic>
#include <cstdlib>
#include <ctime>
#include <mutex>
#include <set>
#include <shared_mutex>
#include <string>
#include <unordered_map>
#include <utility>
#include <vector>

namespace
{
    char const* PREFIX = "AiPlayerbot.CoaWorld.StartingArea.";

    std::atomic<bool> enabled{ true };
    std::atomic<std::uint8_t> villageMaxLevel{ 10 };
    std::atomic<bool> zoneRule{ true };
    std::atomic<std::uint8_t> zoneMargin{ 8 };
    std::atomic<std::uint32_t> evictSeconds{ 15 };
    std::atomic<float> villageRadius{ 400.0f };
    std::atomic<bool> cityLifeExempt{ true };

    std::shared_mutex listsLock;
    std::vector<std::uint32_t> extraZones;
    std::vector<std::uint32_t> extraVillages;

    // The bot last moved out of a starting area, so a realm that keeps the bot at a spot does not teleport it every
    // scan.
    std::mutex movedLock;
constexpr std::uint32_t TICK_MS = 5000;
std::mutex tickLock;
std::unordered_map<std::uint32_t, std::uint32_t> tickAt;
    std::unordered_map<std::uint32_t, time_t> moved;

    // The resident we last spared from a move, so a bot kept in place is reported once every few minutes.
    constexpr std::uint32_t EXEMPT_LOG_SECONDS = 300;
    std::mutex exemptLock;
    std::unordered_map<std::uint32_t, time_t> exempted;

    CoaStartingAreas::Settings CurrentSettings()
    {
        CoaStartingAreas::Settings settings;
        settings.enabled = enabled.load(std::memory_order_relaxed);
        settings.villageMaxLevel = villageMaxLevel.load(std::memory_order_relaxed);
        settings.zoneRule = zoneRule.load(std::memory_order_relaxed);
        settings.zoneMargin = zoneMargin.load(std::memory_order_relaxed);
        settings.evictSeconds = evictSeconds.load(std::memory_order_relaxed);
        settings.villageRadius = villageRadius.load(std::memory_order_relaxed);
        settings.cityLifeExempt = cityLifeExempt.load(std::memory_order_relaxed);
        return settings;
    }

    CoaStartingAreas::Lists CurrentLists()
    {
        CoaStartingAreas::Lists lists;
        lists.extraZones = extraZones.data();
        lists.extraZoneCount = extraZones.size();
        lists.extraVillages = extraVillages.data();
        lists.extraVillageCount = extraVillages.size();
        return lists;
    }

    // "1, 12 14,10144": the ids of a list, commas or spaces as separators, anything else ignored.
    std::vector<std::uint32_t> ParseIds(std::string const& text)
    {
        std::vector<std::uint32_t> ids;
        std::set<std::uint32_t> seen;
        std::size_t i = 0;
        while (i < text.size())
        {
            while (i < text.size() && (text[i] == ',' || text[i] == ' ' || text[i] == '\t'))
                ++i;
            if (i >= text.size())
                break;
            char* end = nullptr;
            unsigned long const id = std::strtoul(text.c_str() + i, &end, 10);
            if (end == text.c_str() + i)
            {
                ++i;
                continue;
            }
            i = end - text.c_str();
            if (id && id <= 0xFFFFu && seen.insert(std::uint32_t(id)).second)
                ids.push_back(std::uint32_t(id));
        }
        return ids;
    }

    void LoadSettings()
    {
        enabled.store(sConfigMgr->GetOption<bool>(std::string(PREFIX) + "Enable", true, false));
        villageMaxLevel.store(std::uint8_t(std::min<std::uint32_t>(
            sConfigMgr->GetOption<std::uint32_t>(std::string(PREFIX) + "VillageMaxLevel", 10, false), 60)));
        zoneRule.store(sConfigMgr->GetOption<bool>(std::string(PREFIX) + "ZoneRule", true, false));
        zoneMargin.store(std::uint8_t(std::min<std::uint32_t>(
            sConfigMgr->GetOption<std::uint32_t>(std::string(PREFIX) + "ZoneMargin", 8, false), 40)));
        evictSeconds.store(sConfigMgr->GetOption<std::uint32_t>(std::string(PREFIX) + "EvictSeconds", 15, false));
        villageRadius.store(std::max<float>(
            sConfigMgr->GetOption<float>(std::string(PREFIX) + "VillageRadius", 400.0f, false), 0.0f));
        cityLifeExempt.store(sConfigMgr->GetOption<bool>(std::string(PREFIX) + "CityLifeExempt", true, false));

        std::vector<std::uint32_t> zones =
            ParseIds(sConfigMgr->GetOption<std::string>(std::string(PREFIX) + "Zones", "", false));
        std::vector<std::uint32_t> villages =
            ParseIds(sConfigMgr->GetOption<std::string>(std::string(PREFIX) + "Villages", "", false));

        std::unique_lock<std::shared_mutex> lock(listsLock);
        extraZones = std::move(zones);
        extraVillages = std::move(villages);
    }
}

void CoaStartingAreasFilter(Player* bot, std::vector<WorldLocation>& locs)
{
    if (!bot || locs.empty() || !enabled.load(std::memory_order_relaxed))
        return;

    CoaStartingAreas::Settings const settings = CurrentSettings();
    std::uint8_t const level = bot->GetLevel();

    std::shared_lock<std::shared_mutex> lock(listsLock);
    CoaStartingAreas::Lists const lists = CurrentLists();

    std::vector<WorldLocation> kept;
    kept.reserve(locs.size());
    for (WorldLocation const& loc : locs)
    {
        std::uint32_t const zone = sMapMgr->GetZoneId(PHASEMASK_NORMAL, loc);
        std::uint32_t const area =
            sMapMgr->GetAreaId(PHASEMASK_NORMAL, loc.GetMapId(), loc.GetPositionX(), loc.GetPositionY(),
                               loc.GetPositionZ());
        if (CoaStartingAreas::KeepsSpot(lists, settings, level, loc.GetMapId(), loc.GetPositionX(), loc.GetPositionY(),
                                        zone, area))
            kept.push_back(loc);
    }

    // A bot above the band of every destination left is not sent to one of them: the caller keeps it where it is and
    // the next scan tries again.
    locs = std::move(kept);
}

namespace
{
// A bot whose AI the caller already holds: the recovery scan and the bot's own update both pass theirs, so
// that the check never has to guess whether the AI is there.
bool CheckAndEvict(Player* bot, PlayerbotAI* botAI)
{
    if (!bot || !enabled.load(std::memory_order_relaxed) || bot->IsBeingTeleported() || bot->InBattleground() ||
        bot->InArena() || (bot->GetMap() && bot->GetMap()->Instanceable()))
        return false;

    std::uint32_t const guid = bot->GetGUID().GetCounter();
    if (RandomBotLevelMgr::IsHeld(bot->GetGUID()) || !sRandomPlayerbotMgr.IsRandomBot(bot))
        return false;

    CoaStartingAreas::Settings const settings = CurrentSettings();
    CoaStartingAreas::Verdict const verdict = [&]
    {
        std::shared_lock<std::shared_mutex> lock(listsLock);
        CoaStartingAreas::Lists const lists = CurrentLists();
        return CoaStartingAreas::Check(lists, settings, bot->GetLevel(), bot->GetZoneId(), bot->GetAreaId(),
                                       bot->GetMapId(), bot->GetPositionX(), bot->GetPositionY());
    }();

    if (verdict == CoaStartingAreas::Verdict::Fine)
        return false;

    if (settings.cityLifeExempt && CoaCityLife::IsResident(bot))
    {
        time_t const exemptNow = time(nullptr);
        bool log = false;
        {
            std::lock_guard<std::mutex> lock(exemptLock);
            auto it = exempted.find(guid);
            if (it == exempted.end() || exemptNow - it->second >= time_t(EXEMPT_LOG_SECONDS))
            {
                if (exempted.size() > 4096)
                    exempted.clear();
                exempted[guid] = exemptNow;
                log = true;
            }
        }
        if (log)
            CoaWorld::LogEvent("startingareaexempt", bot->GetName(),
                               Acore::StringFormat("level {} stays in a starting area (zone {}, area {}) as a "
                                                   "City Life resident",
                                                   bot->GetLevel(), bot->GetZoneId(), bot->GetAreaId()));
        return false;
    }

    time_t const now = time(nullptr);
    {
        std::lock_guard<std::mutex> lock(movedLock);
        auto it = moved.find(guid);
        if (it != moved.end() && now - it->second < time_t(settings.evictSeconds))
            return false;
        moved[guid] = now;
    }

    if (botAI)
        botAI->rpgInfo.ChangeToIdle();
    bot->GetMotionMaster()->Clear();
    bot->StopMoving();
    sRandomPlayerbotMgr.RandomTeleportForLevel(bot);

    CoaWorld::LogEvent("startingarea", bot->GetName(),
                       Acore::StringFormat("level {} out of a starting area (zone {}, area {})", bot->GetLevel(),
                                           bot->GetZoneId(), bot->GetAreaId()));
    return true;
}
}  // namespace

bool CoaStartingAreasCheck(Player* bot) { return CheckAndEvict(bot, bot ? GET_PLAYERBOT_AI(bot) : nullptr); }

bool CoaStartingAreasTick(Player* bot, PlayerbotAI* botAI)
{
    if (!bot || !botAI || !enabled.load(std::memory_order_relaxed))
        return false;

    std::uint32_t const guid = bot->GetGUID().GetCounter();
    std::uint32_t const now = getMSTime();
    {
        std::lock_guard<std::mutex> lock(tickLock);
        auto it = tickAt.find(guid);
        if (it != tickAt.end() && now - it->second < TICK_MS)
            return false;
        tickAt[guid] = now;
        if (tickAt.size() > 2048)
            for (auto itr = tickAt.begin(); itr != tickAt.end();)
                itr = now - itr->second > 10 * TICK_MS ? tickAt.erase(itr) : std::next(itr);
    }
    return CheckAndEvict(bot, botAI);
}

class CoaWorldStartingAreasWorldScript : public WorldScript
{
public:
    CoaWorldStartingAreasWorldScript() : WorldScript("CoaWorldStartingAreasWorldScript",
                                                     { WORLDHOOK_ON_AFTER_CONFIG_LOAD, WORLDHOOK_ON_STARTUP })
    {
    }

    void OnAfterConfigLoad(bool /*reload*/) override { LoadSettings(); }

    void OnStartup() override { LoadSettings(); }
};

void AddSC_coa_world_starting_areas()
{
    new CoaWorldStartingAreasWorldScript();
}
