#include "CoaBotGroupRules.h"

#include <cassert>

int main()
{
    std::uint32_t const limit = CoaBotGroupRules::MaxBotsPerPlayer;
    assert(limit == 4);

    // A group of bots only (their own leveling parties, the Party5 and guild activities of CoA World): no limit, it
    // fills up as before.
    assert(CoaBotGroupRules::AllowsAnotherBot(false, 0));
    assert(CoaBotGroupRules::AllowsAnotherBot(false, limit));
    assert(CoaBotGroupRules::AllowsAnotherBot(false, 25));

    // Beside a player: the fourth bot joins, the fifth recruit or invitation is refused.
    assert(CoaBotGroupRules::AllowsAnotherBot(true, 0));
    assert(CoaBotGroupRules::AllowsAnotherBot(true, 1));
    assert(CoaBotGroupRules::AllowsAnotherBot(true, limit - 1));
    assert(!CoaBotGroupRules::AllowsAnotherBot(true, limit));
    assert(!CoaBotGroupRules::AllowsAnotherBot(true, limit + 1));
    assert(!CoaBotGroupRules::AllowsAnotherBot(true, 40));
    return 0;
}
