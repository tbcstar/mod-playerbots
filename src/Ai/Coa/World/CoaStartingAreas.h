/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#ifndef COA_STARTING_AREAS_H
#define COA_STARTING_AREAS_H

#include <cstddef>
#include <cstdint>

// CoA World: where new characters start, and the levels a random bot may stand there at.
//
// A player who creates a character sees the same bots as everywhere else: a level 1 goblin in the Valley of Trials
// had level 1 to 60 bots passing by. Two rules, both in Check:
//  - a newbie village takes bots up to VillageMaxLevel only (default 10, the level band of the zone it stands in):
//    a bot promoted to level 60 while it stood in the valley is moved out at the next recovery scan;
//  - a starter zone takes no bot far above it either: the top level of the zone (CoaWorldZoneLevels.h puts the six
//    classic ones at 1-10) plus ZoneMargin says when (a level 60 in Durotar), the same rule that sends a bot out of a
//    zone far below it. A bot just passing through on its way to a capital is below that margin.
// Alt bots (a real player's own) are left alone: their master decides where they stand.
//
// The zones: the six playercreateinfo starts characters in (Dun Morogh, Elwynn, Durotar, Mulgore, Teldrassil, Tirisfal)
// plus Eversong Woods and Azuremyst Isle for a realm that starts characters there. CoA draws the villages of those
// zones as areas of their own in its client's AreaTable, and the game reports them as the zone of a character standing
// in them (verified on the test realm: 10138 Northshire, 10139 Coldridge, 10140 Deathknell, 10143 Shadowglen,
// 10144 Valley of Trials, 10146 Camp Narache, 10197 Northshire Abbey), which is why they are listed apart from the
// zones. The start position of each zone is the one playercreateinfo gives: a character just outside a village whose
// area is not listed yet is still caught by the radius.

namespace CoaStartingAreas
{
    // A starting zone: its id, its map and the position playercreateinfo starts characters at (the village centre).
    struct StartZone
    {
        std::uint32_t zoneId;
        std::uint32_t mapId;
        float x;
        float y;
    };

    inline constexpr StartZone STARTER_ZONES[] = {
        { 1, 0, -6240.3f, 331.0f },         // Dun Morogh: Coldridge Valley
        { 12, 0, -8950.0f, -132.5f },       // Elwynn Forest: Northshire Valley
        { 14, 1, -618.5f, -4251.7f },       // Durotar: Valley of Trials
        { 85, 0, 1676.7f, 1678.3f },        // Tirisfal Glades: Deathknell
        { 141, 1, 10311.3f, 832.5f },       // Teldrassil: Shadowglen
        { 215, 1, -2917.6f, -258.0f },      // Mulgore: Camp Narache
        { 3430, 530, 9494.0f, -6809.0f },   // Eversong Woods: Sunstrider Isle
        { 3524, 530, -3951.0f, -11680.0f }, // Azuremyst Isle: Azure Watch
    };

    // The villages CoA reports as a zone of their own (the ids comments give are the zones they stand in).
    inline constexpr std::uint32_t STARTER_VILLAGES[] = {
        10138, // Northshire Valley, Elwynn Forest
        10139, // Coldridge Valley, Dun Morogh
        10140, // Deathknell, Tirisfal Glades
        10143, // Shadowglen, Teldrassil
        10144, // Valley of Trials, Durotar
        10146, // Camp Narache, Mulgore
        10197, // Northshire Abbey, Elwynn Forest
    };

    // The built-in lists, and the ids a server adds to them (AiPlayerbot.CoaWorld.StartingArea.Zones / .Villages).
    struct Lists
    {
        std::uint32_t const* extraZones = nullptr;
        std::size_t extraZoneCount = 0;
        std::uint32_t const* extraVillages = nullptr;
        std::size_t extraVillageCount = 0;
    };

    inline bool InList(std::uint32_t const* ids, std::size_t count, std::uint32_t id)
    {
        for (std::size_t i = 0; i < count; ++i)
            if (ids[i] == id)
                return true;
        return false;
    }

    inline bool IsStarterZone(Lists const& lists, std::uint32_t id)
    {
        for (StartZone const& zone : STARTER_ZONES)
            if (zone.zoneId == id)
                return true;
        return InList(lists.extraZones, lists.extraZoneCount, id);
    }

    inline bool IsStarterVillage(Lists const& lists, std::uint32_t id)
    {
        for (std::uint32_t village : STARTER_VILLAGES)
            if (village == id)
                return true;
        return InList(lists.extraVillages, lists.extraVillageCount, id);
    }

    // Within radius of the start position of a zone on that map (a character in a village CoA has not listed yet, or
    // in the part of the zone the village spills into).
    inline bool NearStart(Lists const& lists, std::uint32_t mapId, float x, float y, float radius)
    {
        for (StartZone const& zone : STARTER_ZONES)
        {
            if (zone.mapId != mapId)
                continue;
            float const dx = x - zone.x, dy = y - zone.y;
            if (dx * dx + dy * dy <= radius * radius)
                return true;
        }
        // A zone added by the server has no start position: only its id counts.
        (void)lists;
        return false;
    }

    struct Settings
    {
        bool enabled = true;
        // The highest level a bot may have in a newbie village: the level band of the starting zone.
        std::uint8_t villageMaxLevel = 10;
        // The zone-wide rule as well (a level 60 in the rest of a starter zone). Off keeps the towns a realm fills
        // inside a starter zone (Goldshire, Razor Hill, Brill) for whichever manager sends bots there.
        bool zoneRule = true;
        // How far above its top level a starter zone may hold a bot (a level 60 in Durotar).
        std::uint8_t zoneMargin = 8;
        // Seconds before the same bot is moved again (the recovery scan runs every 15 seconds).
        std::uint32_t evictSeconds = 15;
        // Yards around a start position counted as the village.
        float villageRadius = 400.0f;
        // Leave a bot where it is when mod-playerbots-immersion keeps it as a City Life resident: the towns inside
        // a starter zone are filled by that manager, and its own level rule (CityLife.NewbieTown.MaxLevel) already
        // bounds who may live there.
        bool cityLifeExempt = true;
    };

    enum class Verdict : std::uint8_t
    {
        Fine = 0,
        TooHighInVillage, // above the level band of the starting area it stands in
        TooHighInZone,    // far above the starter zone it stands in
    };

    inline bool IsVillage(Lists const& lists, std::uint32_t zoneId, std::uint32_t areaId, std::uint32_t mapId,
                          float x, float y, float radius)
    {
        return IsStarterVillage(lists, zoneId) || IsStarterVillage(lists, areaId) ||
               (IsStarterZone(lists, zoneId) && NearStart(lists, mapId, x, y, radius));
    }

    // Top level of a starter zone: the six classic ones and the two the CoA realm does not start characters in are
    // 1-10, as CoaWorldZoneLevels.h says for the six.
    inline std::uint8_t ZoneTop(Lists const& lists, std::uint32_t zoneId)
    {
        return IsStarterZone(lists, zoneId) ? 10 : 0;
    }

    inline Verdict Check(Lists const& lists, Settings const& settings, std::uint8_t level, std::uint32_t zoneId,
                         std::uint32_t areaId, std::uint32_t mapId, float x, float y)
    {
        if (!settings.enabled)
            return Verdict::Fine;
        if (IsVillage(lists, zoneId, areaId, mapId, x, y, settings.villageRadius))
            return level > settings.villageMaxLevel ? Verdict::TooHighInVillage : Verdict::Fine;
        if (!settings.zoneRule)
            return Verdict::Fine;
        std::uint8_t const top = ZoneTop(lists, zoneId);
        if (top && level > top + settings.zoneMargin)
            return Verdict::TooHighInZone;
        return Verdict::Fine;
    }

    // A place a bot of that level may be sent to (RandomTeleportForLevel): a village up to VillageMaxLevel, a starter
    // zone up to its top level plus the margin.
    inline bool KeepsSpot(Lists const& lists, Settings const& settings, std::uint8_t level, std::uint32_t mapId,
                          float x, float y, std::uint32_t zoneId, std::uint32_t areaId)
    {
        return Check(lists, settings, level, zoneId, areaId, mapId, x, y) == Verdict::Fine;
    }
}

#endif
