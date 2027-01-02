/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#ifndef PLAYERBOTS_COAORPHANRULES_H
#define PLAYERBOTS_COAORPHANRULES_H

#include <cstdint>

// AiPlayerbot.CoaOrphanGroupReleaseDelay: a group of random bots whose player is gone (RandomPlayerbotMgr).
namespace CoaOrphanRules
{
// Default of AiPlayerbot.CoaOrphanGroupReleaseDelay: five minutes offline before the bots leave the group.
inline constexpr std::uint32_t DefaultReleaseSeconds = 300;

// A raid can hold several parties whose real players each invited their own four random bots. The bots of a
// player who logs out are not handed to another player of the raid: they leave the raid after two minutes offline.
inline constexpr std::uint32_t DefaultRaidOwnerReleaseSeconds = 120;

// otherHolder: a connected member that is no random bot (a player, a selfbot, an alt or addclass bot): never orphan.
// characterOffline: a member that is a player's character, offline (the core keeps him in his raid).
// masterGone: a bot whose master is a real player out of the group (/leave, still connected).
// bornAroundPlayer (3.3.1): a real player was seen in this group; none is left now (/leave, then a logout: his bots'
// master was cleared, so masterGone no longer tells it). A group of random bots that never held a player (their
// leveling parties) is none of these and is never touched.
inline bool Orphan(bool otherHolder, bool characterOffline, bool masterGone, bool bornAroundPlayer)
{
    return !otherHolder && (characterOffline || masterGone || bornAroundPlayer);
}

// The player left it (he does not come back to it): released after 30 seconds at most, not the full delay.
inline bool Left(bool otherHolder, bool characterOffline, bool masterGone, bool bornAroundPlayer)
{
    return Orphan(otherHolder, characterOffline, masterGone, bornAroundPlayer) && !characterOffline;
}

// ProcessBot may leave a group whose leader is a random bot only when no real player is in it and the group is not
// waiting for the orphan release (the core hands the lead to a random bot after two minutes offline).
inline bool RandomLeaderMayLeave(bool groupHasRealPlayer, bool orphanReleasePending)
{
    return !groupHasRealPlayer && !orphanReleasePending;
}

inline bool RaidOwnerBotDueForRelease(bool raidGroup, bool ownerOffline, bool stillInGroup, std::uint32_t offlineSeconds)
{
    return raidGroup && ownerOffline && stillInGroup && offlineSeconds >= DefaultRaidOwnerReleaseSeconds;
}
}  // namespace CoaOrphanRules

#endif
