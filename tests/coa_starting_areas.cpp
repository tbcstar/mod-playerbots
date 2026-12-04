/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

// CoA World: no bot above its level band in a newbie village or in a starter zone (CoaStartingAreas.h).
// Build and run on its own: g++ -std=c++17 -Isrc/Ai/Coa/World tests/coa_starting_areas.cpp -o /tmp/coa_starting_areas

#include "CoaStartingAreas.h"

#include <cassert>
#include <cstdio>
#include <initializer_list>

using namespace CoaStartingAreas;

int main()
{
    Lists const lists;  // the built-in lists
    Settings const defaults;

    // The villages CoA reports as a zone of their own: a level 1 to 10 bot is at home, a level 11 or 60 is not.
    for (std::uint32_t id : { 10138u, 10139u, 10140u, 10143u, 10144u, 10146u, 10197u })
    {
        assert(IsStarterVillage(lists, id));
        assert(Check(lists, defaults, 1, id, 0, 0, 0.0f, 0.0f) == Verdict::Fine);
        assert(Check(lists, defaults, 10, id, 0, 0, 0.0f, 0.0f) == Verdict::Fine);
        assert(Check(lists, defaults, 11, id, 0, 0, 0.0f, 0.0f) == Verdict::TooHighInVillage);
        assert(Check(lists, defaults, 60, id, 0, 0, 0.0f, 0.0f) == Verdict::TooHighInVillage);
    }

    // The eight starting zones: the six playercreateinfo ones and the two a BC realm starts characters in.
    for (std::uint32_t id : { 1u, 12u, 14u, 85u, 141u, 215u, 3430u, 3524u })
        assert(IsStarterZone(lists, id));

    // The start position of each zone is its village, on the map of the zone: the radius catches a character whose
    // area CoA has not listed yet.
    assert(Check(lists, defaults, 60, 14, 0, 1, -618.5f, -4251.7f) == Verdict::TooHighInVillage);
    assert(Check(lists, defaults, 9, 14, 0, 1, -618.5f, -4251.7f) == Verdict::Fine);
    assert(Check(lists, defaults, 60, 12, 0, 0, -8940.0f, -120.0f) == Verdict::TooHighInVillage);
    // The same position on another map is not the village of this one.
    assert(Check(lists, defaults, 60, 14, 0, 0, -618.5f, -4251.7f) == Verdict::TooHighInZone);

    // Away from the village, the zone's own band decides (1-10 plus the margin): a level 60 in Durotar, not a bot
    // passing through to Orgrimmar.
    assert(Check(lists, defaults, 60, 14, 0, 1, 300.0f, -4695.0f) == Verdict::TooHighInZone);
    assert(Check(lists, defaults, 30, 14, 0, 1, 300.0f, -4695.0f) == Verdict::TooHighInZone);
    assert(Check(lists, defaults, 18, 14, 0, 1, 300.0f, -4695.0f) == Verdict::Fine);
    assert(Check(lists, defaults, 15, 14, 0, 1, 300.0f, -4695.0f) == Verdict::Fine);

    // Zones that are not starting zones decide nothing here: capitals, the higher zones, the 58-60 content.
    assert(!IsStarterZone(lists, 1637));
    assert(!IsStarterZone(lists, 1519));
    assert(Check(lists, defaults, 60, 1637, 0, 1, 0.0f, 0.0f) == Verdict::Fine);
    assert(Check(lists, defaults, 60, 1519, 0, 0, 0.0f, 0.0f) == Verdict::Fine);
    assert(Check(lists, defaults, 60, 139, 0, 0, 0.0f, 0.0f) == Verdict::Fine);
    // A village of the realm's own list, and a zone of it.
    std::uint32_t const extraZones[] = { 999 };
    std::uint32_t const extraVillages[] = { 10199 };
    Lists withExtra;
    withExtra.extraZones = extraZones;
    withExtra.extraZoneCount = 1;
    withExtra.extraVillages = extraVillages;
    withExtra.extraVillageCount = 1;
    assert(IsStarterZone(withExtra, 999));
    assert(IsStarterVillage(withExtra, 10199));
    assert(Check(withExtra, defaults, 60, 999, 0, 0, 0.0f, 0.0f) == Verdict::TooHighInZone);
    assert(Check(withExtra, defaults, 60, 10199, 0, 0, 0.0f, 0.0f) == Verdict::TooHighInVillage);
    assert(!IsStarterZone(lists, 999));

    // Settings: off, a wider village band, a wider margin.
    {
        Settings off = defaults;
        off.enabled = false;
        assert(Check(lists, off, 60, 12, 0, 0, -8950.0f, -132.5f) == Verdict::Fine);

        Settings wide = defaults;
        wide.villageMaxLevel = 20;
        wide.zoneRule = false;  // the village band alone
        assert(Check(lists, wide, 20, 12, 0, 0, -8950.0f, -132.5f) == Verdict::Fine);
        assert(Check(lists, wide, 21, 12, 0, 0, -8950.0f, -132.5f) == Verdict::TooHighInVillage);

        // The zone rule counts the zone's own top (10) plus the margin: a level 60 in Durotar is still out at 20.
        Settings margin = defaults;
        margin.zoneMargin = 20;
        assert(Check(lists, margin, 60, 14, 0, 1, 300.0f, -4695.0f) == Verdict::TooHighInZone);
        assert(Check(lists, margin, 30, 14, 0, 1, 300.0f, -4695.0f) == Verdict::Fine);

        // The zone-wide part off: the villages still hold their band, the rest of the zone is left to the town
        // managers of a realm (Goldshire, Razor Hill, Brill).
        Settings villagesOnly = defaults;
        villagesOnly.zoneRule = false;
        assert(Check(lists, villagesOnly, 60, 14, 0, 1, 300.0f, -4695.0f) == Verdict::Fine);
        assert(Check(lists, villagesOnly, 60, 14, 0, 1, -618.5f, -4251.7f) == Verdict::TooHighInVillage);
        assert(Check(lists, villagesOnly, 60, 10144, 0, 1, 0.0f, 0.0f) == Verdict::TooHighInVillage);

        Settings radius = defaults;
        radius.villageRadius = 2000.0f;
        assert(Check(lists, radius, 60, 14, 0, 1, 300.0f, -4695.0f) == Verdict::TooHighInVillage);
    }

    // A destination: a level 60 is never sent to a village or a starter zone; a level 8 bot still is.
    assert(!KeepsSpot(lists, defaults, 60, 1, -618.5f, -4251.7f, 14, 0));
    assert(!KeepsSpot(lists, defaults, 60, 0, -8950.0f, -132.5f, 12, 10138));
    assert(KeepsSpot(lists, defaults, 8, 1, -618.5f, -4251.7f, 14, 0));
    assert(KeepsSpot(lists, defaults, 60, 1, 1000.0f, 1000.0f, 17, 0));  // the Barrens
    assert(KeepsSpot(lists, defaults, 60, 1, 0.0f, 0.0f, 1637, 0));      // Orgrimmar

    std::puts("coa_starting_areas: ok");
    return 0;
}
