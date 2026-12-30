/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#ifndef PLAYERBOTS_COASTANDBYIDLERULES_H
#define PLAYERBOTS_COASTANDBYIDLERULES_H

#include <cstdint>

// AiPlayerbot.CoaStandbyIdleReturnMinutes: a random bot of the standby pool used by a player and left idle again is
// put back at the parking spot it had before, after a while (PlayerbotAI::CoaStandbyIdleTick).
namespace CoaStandbyIdleRules
{
// Default of AiPlayerbot.CoaStandbyIdleReturnMinutes: five minutes idle before it goes back to its parking spot.
inline constexpr std::uint32_t DefaultReturnMinutes = 5;
// At most one look per second and bot.
inline constexpr std::uint32_t CheckIntervalMs = 1000;

// homeSet: the parking spot of the bot was seen; returnedHome: already put back there; idleSince: when the bot
// became idle in the pool (getMSTime); now: getMSTime; idleMs: the configured delay.
inline bool ReturnDue(bool homeSet, bool returnedHome, std::uint32_t idleSince, std::uint32_t now, std::uint32_t idleMs)
{
    if (!homeSet || returnedHome || !idleSince || !idleMs)
        return false;
    return static_cast<std::uint32_t>(now - idleSince) >= idleMs;
}

// Within two yards (squared: four) on the same map: the bot is already at its parking spot, no teleport is needed.
inline bool AtHome(std::uint32_t mapId, float x, float y, float z, std::uint32_t homeMapId, float homeX, float homeY,
                   float homeZ)
{
    if (mapId != homeMapId)
        return false;
    float const dx = x - homeX;
    float const dy = y - homeY;
    float const dz = z - homeZ;
    return dx * dx + dy * dy + dz * dz <= 4.0f;
}
}  // namespace CoaStandbyIdleRules

#endif
