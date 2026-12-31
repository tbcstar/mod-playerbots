/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#ifndef COA_BOT_GROUP_RULES_H
#define COA_BOT_GROUP_RULES_H

#include <cstdint>

// A player keeps this many bots at most in his party or raid: the recruit of one more (".playerbots coa tank|heal|dps",
// the SquidBots bar) and the invitation of one more (a hand invitation, an alt bot, or a bot inviting into the player's
// raid) are refused, and ".playerbots coa raid" is out of reach, a raid built of bots taking at least five of them.
namespace CoaBotGroupRules
{
inline constexpr std::uint32_t MaxBotsPerPlayer = 4;

// groupHoldsRealPlayer: the group already holds a real player, or the invitation would put the bot beside one. A group
// of bots only (their own leveling parties, the Party5 and guild activities of CoA World) keeps filling up as before.
inline bool AllowsAnotherBot(bool groupHoldsRealPlayer, std::uint32_t botsInGroup)
{
    return !groupHoldsRealPlayer || botsInGroup < MaxBotsPerPlayer;
}
}  // namespace CoaBotGroupRules

#endif
