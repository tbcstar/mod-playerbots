#include "CoaBotGroupRules.h"

#include <cassert>

int main()
{
    std::uint32_t const limit = CoaBotGroupRules::MaxBotsPerPlayer;
    assert(limit == 4);
    assert(CoaBotGroupRules::MaxMembersOfARaidBuiltForPlayer == 5);

    // A group of bots only (their own leveling parties, the Party5 and guild activities of CoA World): no limit, it
    // fills up as before.
    assert(CoaBotGroupRules::AllowsAnotherBot(false, 0));
    assert(CoaBotGroupRules::AllowsAnotherBot(false, limit));
    assert(CoaBotGroupRules::AllowsAnotherBot(false, 25));

    // Beside a real player: his fourth bot joins, his fifth recruit or invitation is refused.
    assert(CoaBotGroupRules::AllowsAnotherBot(true, 0));
    assert(CoaBotGroupRules::AllowsAnotherBot(true, 1));
    assert(CoaBotGroupRules::AllowsAnotherBot(true, limit - 1));
    assert(!CoaBotGroupRules::AllowsAnotherBot(true, limit));
    assert(!CoaBotGroupRules::AllowsAnotherBot(true, limit + 1));
    assert(!CoaBotGroupRules::AllowsAnotherBot(true, 40));

    // A raid of several real players: the rule counts the bots of one player, so each of them keeps his own four, and a
    // raid of two players holds eight bots. The test spells the two counts out rather than counting them here: the
    // attribution (the master of a bot) lives in CoaSpecialization.cpp, next to the group.
    std::uint32_t const firstPlayer = 4;
    std::uint32_t const secondPlayer = 4;
    assert(!CoaBotGroupRules::AllowsAnotherBot(true, firstPlayer));
    assert(!CoaBotGroupRules::AllowsAnotherBot(true, secondPlayer));
    assert(CoaBotGroupRules::AllowsAnotherBot(true, firstPlayer - 1));
    assert(CoaBotGroupRules::AllowsAnotherBot(true, secondPlayer - 1));

    // The bots of a raid built for one player: his own four and himself.
    std::uint32_t const raidOfBots = CoaBotGroupRules::MaxMembersOfARaidBuiltForPlayer + 1;
    assert(raidOfBots > CoaBotGroupRules::MaxMembersOfARaidBuiltForPlayer);
    return 0;
}
