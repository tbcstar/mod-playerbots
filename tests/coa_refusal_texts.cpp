// The refusals of the bots in four languages (src/Mgr/Security/CoaRefusalTexts.h).
#include "Mgr/Security/CoaRefusalTexts.h"

#undef NDEBUG
#include <cassert>
#include <iterator>
#include <string>

using namespace CoaRefusalTexts;

int main()
{
    // One row per refusal, in the order of the enum, each in every language.
    assert(std::size(LINES) == static_cast<std::size_t>(Refusal::Cannot) + 1);
    for (std::size_t i = 0; i < std::size(LINES); ++i)
    {
        assert(static_cast<std::size_t>(LINES[i].refusal) == i);
        std::string const en = LINES[i].en, fr = LINES[i].fr, de = LINES[i].de, zh = LINES[i].zh;
        assert(!en.empty() && !fr.empty() && !de.empty() && !zh.empty());
        assert(fr != en && de != en && fr != de);
        assert(zh != en && zh != fr && zh != de);
        // A chat line holds 255 bytes; the colours and the names come on top.
        assert(en.size() < 120 && fr.size() < 120 && de.size() < 120 && zh.size() < 120);
    }

    // English is word for word what it was; a language without lines gets it too.
    assert(Text(Refusal::Busy, 0) == std::string("I'm kind of busy now"));
    assert(Text(Refusal::QueueBg, 0) == std::string("I am in a queue for BG. Will do it later"));
    assert(Text(Refusal::QueueBg, 6) == std::string(Text(Refusal::QueueBg, 0)));
    assert(Text(Refusal::Invite, FRENCH) == std::string("Invite-moi d'abord dans ton groupe"));
    assert(Text(Refusal::Invite, GERMAN) == std::string("Lade mich zuerst in deine Gruppe ein"));
    assert(Text(Refusal::Busy, CHINESE) == std::string("我现在有点忙"));
    assert(Text(Refusal::QueueLfg, CHINESE) == std::string("我正在排副本，回头再做"));

    // The leader's name, in the four languages.
    assert(InGroupWith("Aldric", 0) == "I am in a group with Aldric. You can ask him for invite.");
    for (std::uint32_t const locale : {0u, FRENCH, GERMAN, CHINESE})
    {
        std::string const line = InGroupWith("Aldric", locale);
        assert(line.find("Aldric") != std::string::npos && line.find('<') == std::string::npos);
    }
}
