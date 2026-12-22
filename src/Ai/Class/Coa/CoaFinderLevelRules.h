/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#ifndef _PLAYERBOT_COAFINDERLEVELRULES_H
#define _PLAYERBOT_COAFINDERLEVELRULES_H

#include <cstdint>
#include <string>

// CoA 3.3.2 (AiPlayerbot.CoaLive.InviteFinderLevel): a bot invited by hand that would keep its player's group out of
// the Dungeon Finder. A level 18 player had a level 1 tank in the group and an empty dungeon list (Discord, 27/11):
// the finder takes no one under level 15, and at the level cap no one below the player's level. The bots of the
// SquidBots bar are rebuilt at the player's level before they join (PrepareCoaRecruit); one invited by hand was not.
namespace CoaFinderLevelRules
{
struct CoaLevelBand
{
    uint32_t lower;
    uint32_t upper;
};

inline CoaLevelBand GetCoaBand(uint32_t level)
{
    if (level <= 9)
        return {1, 9};
    if (level <= 19)
        return {10, 19};
    if (level <= 29)
        return {20, 29};
    if (level <= 39)
        return {30, 39};
    if (level <= 49)
        return {40, 49};
    if (level <= 54)
        return {50, 54};
    if (level <= 59)
        return {55, 59};
    return {60, 60};
}

inline bool SameBand(uint32_t a, uint32_t b) { return GetCoaBand(a).lower == GetCoaBand(b).lower; }

inline bool CanBorrowAdjacent(uint32_t playerLevel, uint32_t botLevel)
{
    if (playerLevel >= 60 || botLevel >= 60)
        return false;
    long bandGap = long(GetCoaBand(playerLevel).lower) - long(GetCoaBand(botLevel).lower);
    long levelGap = long(playerLevel) - long(botLevel);
    if (bandGap < 0)
        bandGap = -bandGap;
    if (levelGap < 0)
        levelGap = -levelGap;
    return bandGap <= 1 && levelGap <= 3;
}

constexpr uint32_t FINDER_MIN_LEVEL = 15;

inline bool BlocksFinder(uint32_t playerLevel, uint32_t botLevel, uint32_t maxLevel)
{
    return (playerLevel >= FINDER_MIN_LEVEL && botLevel < FINDER_MIN_LEVEL) ||
           (playerLevel >= maxLevel && botLevel < playerLevel);
}

enum class Invited
{
    Accept,   // nothing in the way
    Rebuild,  // a random bot: rebuilt at the player's level, as a bot of the bar
    Refuse,   // a random bot on a realm where bots keep their level (self-found, fresh start): it declines
    Warn      // the player's own character: never changed, the player is told
};

inline Invited ForInvite(bool blocks, bool randomBot, bool keepsLevel)
{
    if (!blocks)
        return Invited::Accept;
    if (!randomBot)
        return Invited::Warn;
    return keepsLevel ? Invited::Refuse : Invited::Rebuild;
}

inline std::string Why(uint32_t playerLevel, uint32_t maxLevel)
{
    return playerLevel >= maxLevel && playerLevel >= FINDER_MIN_LEVEL ? "随机副本不接收低于你等级的玩家"
                                                                        : "随机副本不接收 15 级以下的玩家";
}

// keptMode: "自给自足模式", "本服"。
inline std::string Text(Invited what, std::string const& bot, uint32_t botLevel, uint32_t playerLevel, uint32_t maxLevel,
                        std::string const& keptMode)
{
    std::string const level = bot + " 当前是 " + std::to_string(botLevel) + " 级";
    switch (what)
    {
        case Invited::Rebuild:
            return bot + " 原本是 " + std::to_string(botLevel) + " 级：因为" + Why(playerLevel, maxLevel) +
                   "，已把它提升到你的等级。";
        case Invited::Refuse:
            return level + "，而且机器人保持自身等级（" + keptMode + "）：它谢绝了，因为" + Why(playerLevel, maxLevel) +
                   "。";
        case Invited::Warn:
            return level + "：因为" + Why(playerLevel, maxLevel) + "，带着它排不进随机副本。";
        default:
            return "";
    }
}
}  // namespace CoaFinderLevelRules

#endif
