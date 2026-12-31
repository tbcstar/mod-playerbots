/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#ifndef COA_BOT_GROUP_RULES_H
#define COA_BOT_GROUP_RULES_H

#include <cstdint>

// Each real player of a group brings his own bots: this many at most, whether the group is a party of five or a raid.
// The recruit of one more (".playerbots coa tank|heal|dps", the SquidBots bar), the invitation of one more (a hand
// invitation, an alt bot, or a bot inviting into the player's group) and every direct AddMember path are refused. A
// raid grows past four bots only through the other real players who join it and bring their own four.
namespace CoaBotGroupRules
{
inline constexpr std::uint32_t MaxBotsPerPlayer = 4;

// The bots a raid built for one player holds: his own four and himself.
inline constexpr std::uint32_t MaxMembersOfARaidBuiltForPlayer = MaxBotsPerPlayer + 1;

// ownerIsRealPlayer: the bots would follow a real player. A group of bots only (their own leveling parties, the Party5
// and guild activities of CoA World) keeps filling up as before.
inline bool AllowsAnotherBot(bool ownerIsRealPlayer, std::uint32_t botsOfPlayer)
{
    return !ownerIsRealPlayer || botsOfPlayer < MaxBotsPerPlayer;
}
}  // namespace CoaBotGroupRules

#endif
