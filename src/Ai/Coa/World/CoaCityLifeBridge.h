/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#ifndef COA_CITY_LIFE_BRIDGE_H
#define COA_CITY_LIFE_BRIDGE_H

#include "Player.h"

// mod-playerbots-immersion knows which bots its City Life manager keeps as residents. That module registers its
// answer here; without it the query stays empty and no bot is exempt from a rule. The header is the whole
// dependency, so playerbots never links a symbol of the immersion module.
namespace CoaCityLife
{
    // True for a bot that is a City Life resident right now (in world, not being released).
    using ResidentQuery = bool (*)(Player*);

    inline ResidentQuery& Query()
    {
        static ResidentQuery query = nullptr;
        return query;
    }

    inline void SetResidentQuery(ResidentQuery query) { Query() = query; }

    inline bool IsResident(Player* bot)
    {
        ResidentQuery const query = Query();
        return query != nullptr && bot != nullptr && query(bot);
    }
}

#endif
