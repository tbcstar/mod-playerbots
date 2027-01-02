// Unit check for CoaOrphanRules.h (AiPlayerbot.CoaOrphanGroupReleaseDelay).
#include "CoaOrphanRules.h"
#include <cassert>

int main()
{
    using namespace CoaOrphanRules;
    // A leveling party of random bots that never held a player: never orphan.
    assert(!Orphan(false, false, false, false));
    // A real player, a selfbot, an alt or addclass bot connected in it: never orphan.
    assert(!Orphan(true, true, true, true));
    // Its player logged out and stays in the raid: orphan, the full delay.
    assert(Orphan(false, true, false, true) && !Left(false, true, false, true));
    // Its player left (/leave), still connected: orphan, 30 seconds.
    assert(Orphan(false, false, true, true) && Left(false, false, true, true));
    // The report: /leave, then a logout (the bots' master cleared): orphan by the mark alone, 30 seconds.
    assert(Orphan(false, false, false, true) && Left(false, false, false, true));
    // An offline player's group waits five minutes by default before its random bots are released.
    assert(DefaultReleaseSeconds == 300);
    // A random bot leader does not disband a group that still has a real player or waits for the orphan release.
    assert(!RandomLeaderMayLeave(true, false));
    assert(!RandomLeaderMayLeave(false, true));
    // With no player and no orphan release pending, the old cleanup of a bot-led leveling party still runs.
    assert(RandomLeaderMayLeave(false, false));
    // A raid owner's bots leave his raid after two minutes offline, and only in a raid with him still gone.
    assert(DefaultRaidOwnerReleaseSeconds == 120);
    assert(!RaidOwnerBotDueForRelease(true, true, true, 119));
    assert(RaidOwnerBotDueForRelease(true, true, true, 120));
    assert(!RaidOwnerBotDueForRelease(false, true, true, 120));
    assert(!RaidOwnerBotDueForRelease(true, false, true, 120));
    assert(!RaidOwnerBotDueForRelease(true, true, false, 120));
    return 0;
}
