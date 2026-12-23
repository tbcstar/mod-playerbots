// Stable bot personality rules, alone:
//   cl /nologo /std:c++17 /EHsc /utf-8 /I src\Ai\Coa\Social tests\coa_personality_rules.cpp && coa_personality_rules.exe
#include "CoaPersonalityRules.h"
#include <array>
#include <cassert>
#include <cstdio>
#include <set>
#include <string>

int main()
{
    CoaSoul::Soul soul;
    soul.seed = 0x9e3779b9u;
    soul.archetype = CoaSoul::TRADER;
    soul.sociability = 74;
    soul.pace = 22;
    soul.curiosity = 61;
    soul.greed = 83;
    soul.aggression = 38;

    CoaPersonality::Card const a = CoaPersonality::For(soul, "Human", "Warrior", "Elwynn Forest", false);
    CoaPersonality::Card const b = CoaPersonality::For(soul, "Human", "Warrior", "Elwynn Forest", false);
    assert(a.traits == b.traits && a.tone == b.tone && a.background == b.background);
    assert(a.traits.find(",") != std::string::npos);
    assert(a.background.find("Elwynn Forest") != std::string::npos);
    assert(a.tone.find("bargain") != std::string::npos);
    assert(a.tone.find("asks questions") != std::string::npos);
    assert(a.tone.find("takes their time") != std::string::npos);

    CoaPersonality::Card const fr = CoaPersonality::For(soul, "Humain", "Guerrier", "Foret d'Elwynn", true);
    assert(fr.background.find("Tu es un Humain Guerrier") != std::string::npos);
    assert(fr.tone.find("bonnes affaires") != std::string::npos);
    assert(fr.tone.find("répond") != std::string::npos);

    std::set<uint8_t> seenTraits;
    std::set<std::string> backgrounds;
    for (uint32_t seed = 0; seed < 64; ++seed)
    {
        CoaSoul::Soul s = soul;
        s.seed = seed * 2654435761u + 7;
        std::array<uint8_t, 3> const top = CoaPersonality::TopTraits(s);
        assert(top[0] < 5 && top[1] < 5 && top[2] < 5);
        assert(top[0] != top[1] && top[0] != top[2] && top[1] != top[2]);
        CoaPersonality::Card const card = CoaPersonality::For(s, "Dwarf", "Mage", "Dun Morogh", false);
        std::string const& t = card.traits;
        size_t const first = t.find(", ");
        size_t const second = first == std::string::npos ? first : t.find(", ", first + 2);
        assert(first != std::string::npos && second != std::string::npos);
        assert(t.find(", ", second + 2) == std::string::npos);
        backgrounds.insert(card.background);
    }
    assert(backgrounds.size() >= 5);
    std::puts("coa_personality_rules: OK");
    return 0;
}
