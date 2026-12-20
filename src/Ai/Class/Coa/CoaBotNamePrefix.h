/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#ifndef _PLAYERBOT_COA_BOT_NAME_PREFIX_H
#define _PLAYERBOT_COA_BOT_NAME_PREFIX_H

#include <string>
#include <string_view>

// CoA operation (2026-12-21): every random bot carries 时光 in front of its name - the prefix the realm's
// players read as "a bot". The seeded name table (playerbots_names), the conlang fallback and the rename pass
// at startup all carry it, so a bot can neither be created nor stay without it. One definition only: the SQL
// set, the factory and the rename rules read this header's value; a copy elsewhere would drift from it.
// The prefix costs 6 bytes of the 47 a name may carry (MAX_PLAYER_NAME_BYTES), and a 时光 name of four
// characters passes ObjectMgr::CheckPlayerName under the realm's StrictPlayerNames = 0.
inline constexpr std::string_view COA_BOT_NAME_PREFIX = "时光";

inline bool CoaBotNameHasPrefix(std::string const& name)
{
    return name.size() >= COA_BOT_NAME_PREFIX.size() &&
           name.compare(0, COA_BOT_NAME_PREFIX.size(), COA_BOT_NAME_PREFIX) == 0;
}

// The name in front of the prefix. Callers still decide whether the realm accepts the result
// (ObjectMgr::CheckPlayerName) before they use it.
inline std::string CoaBotPrefixedName(std::string const& name)
{
    if (CoaBotNameHasPrefix(name))
        return name;

    return std::string(COA_BOT_NAME_PREFIX) + name;
}

#endif
