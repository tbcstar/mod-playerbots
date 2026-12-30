#include "Bot/CoaStandbyIdleRules.h"

#include <cassert>

int main()
{
    using namespace CoaStandbyIdleRules;
    std::uint32_t const five = DefaultReturnMinutes * 60000u;
    assert(DefaultReturnMinutes == 5);
    // A bot with no parking spot, already returned, never idle or with the return off is left alone.
    assert(!ReturnDue(false, false, 1000, 1000 + five, five));
    assert(!ReturnDue(true, true, 1000, 1000 + five, five));
    assert(!ReturnDue(true, false, 0, 1000, five));
    assert(!ReturnDue(true, false, 1000, 1000 + five, 0));
    // Idle for 5 minutes: returns at the deadline, not one tick before.
    assert(!ReturnDue(true, false, 1000, 1000 + five - 1, five));
    assert(ReturnDue(true, false, 1000, 1000 + five, five));
    // getMSTime wraps around: a start close to the maximum still reaches the deadline.
    std::uint32_t const nearWrap = 0xFFFFFFFFu - 1000;
    assert(!ReturnDue(true, false, nearWrap, nearWrap + five - 1, five));
    assert(ReturnDue(true, false, nearWrap, nearWrap + five, five));
    // Same map and within two yards: already at the parking spot.
    assert(AtHome(0, 10.0f, 20.0f, 30.0f, 0, 10.0f, 20.0f, 30.0f));
    assert(AtHome(0, 11.9f, 20.0f, 30.0f, 0, 10.0f, 20.0f, 30.0f));
    assert(AtHome(0, 10.0f, 20.0f, 32.0f, 0, 10.0f, 20.0f, 30.0f));
    assert(!AtHome(0, 12.1f, 20.0f, 30.0f, 0, 10.0f, 20.0f, 30.0f));
    assert(!AtHome(1, 10.0f, 20.0f, 30.0f, 0, 10.0f, 20.0f, 30.0f));
    return 0;
}
