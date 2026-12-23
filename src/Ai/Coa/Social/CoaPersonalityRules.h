/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#ifndef PLAYERBOTS_COAPERSONALITYRULES_H
#define PLAYERBOTS_COAPERSONALITYRULES_H

#include "CoaSoulRules.h"

#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <string>
#include <utility>

// Stable personality of a random bot: three defining traits, a speaking tone and a short neutral
// background. Everything is derived deterministically from the persisted CoaSoul (guid seed and the five
// traits), so a bot keeps the same personality across sessions and across every conversation. Pure rules.
namespace CoaPersonality
{
struct Card
{
    std::string traits;
    std::string tone;
    std::string background;
};

struct TraitPool
{
    char const* key;
    char const* en[3];
    char const* fr[3];
};

inline TraitPool const& Pool(uint8_t trait)
{
    static TraitPool const pools[5] = {
        {"sociability",
         {"warm and talkative", "friendly with everyone", "reserved and quiet"},
         {"chaleureux et bavard", "amical avec tout le monde", "réservé et discret"}},
        {"pace",
         {"brisk and decisive", "steady and easygoing", "unhurried and relaxed"},
         {"vif et décidé", "posé et facile à vivre", "tranquille et sans hâte"}},
        {"curiosity",
         {"curious about everything", "open to new things", "attached to the familiar"},
         {"curieux de tout", "ouvert aux nouveautés", "attaché au connu"}},
        {"greed",
         {"thrifty and bargain-minded", "practical about money", "generous with coin"},
         {"économe et amateur de bonnes affaires", "pratique avec l'argent", "généreux avec sa bourse"}},
        {"aggression",
         {"competitive and bold", "calm unless provoked", "patient and peaceable"},
         {"compétitif et audacieux", "calme tant qu'on ne le provoque pas", "patient et pacifique"}}};
    return pools[trait < 5 ? trait : 0];
}

inline uint8_t TraitValue(CoaSoul::Soul const& s, uint8_t trait)
{
    switch (trait)
    {
        case 0: return s.sociability;
        case 1: return s.pace;
        case 2: return s.curiosity;
        case 3: return s.greed;
        default: return s.aggression;
    }
}

inline uint8_t TraitBand(uint8_t value)
{
    if (value >= 60)
        return 0;
    if (value >= 40)
        return 1;
    return 2;
}

// The three traits the bot differs from the average the most; ties are resolved from its seed.
inline std::array<uint8_t, 3> TopTraits(CoaSoul::Soul const& s)
{
    std::array<uint8_t, 5> const order = {0, 1, 2, 3, 4};
    std::array<uint8_t, 3> top = {0, 1, 2};
    std::array<uint32_t, 5> score{};
    uint64_t z = CoaSoul::Mix(uint64_t(s.seed) ^ 0x505245534f4e41ull);
    for (uint8_t i = 0; i < 5; ++i)
    {
        z = CoaSoul::Mix(z + i);
        int const delta = std::abs(int(TraitValue(s, i)) - 50);
        score[i] = uint32_t(delta) * 100 + uint32_t(z % 100);
    }
    std::array<uint8_t, 5> sorted = order;
    for (uint8_t i = 0; i < 5; ++i)
        for (uint8_t j = i + 1; j < 5; ++j)
            if (score[sorted[j]] > score[sorted[i]])
                std::swap(sorted[i], sorted[j]);
    top = {sorted[0], sorted[1], sorted[2]};
    return top;
}

inline std::string ToneFor(CoaSoul::Soul const& s, bool fr)
{
    std::string tone;
    switch (s.archetype)
    {
        case CoaSoul::LAZY:
            tone = fr ? "parle sans se presser, avec des phrases courtes et des traits d'humour pince-sans-rire"
                      : "speaks lazily, with short sentences and dry, understated jokes";
            break;
        case CoaSoul::QUESTER:
            tone = fr ? "parle de façon pratique et directe, et va droit au but"
                      : "speaks practically and directly, getting straight to the point";
            break;
        case CoaSoul::WANDERER:
            tone = fr ? "a un ton décontracté et coloré, et aime demander d'où viennent les gens"
                      : "has an easygoing, colourful tone and likes asking people where they come from";
            break;
        case CoaSoul::TRADER:
            tone = fr ? "pèse ses mots comme des prix et ramène souvent la conversation sur les bonnes affaires"
                      : "weighs words like prices and often steers the talk toward a good bargain";
            break;
        default:
            tone = fr ? "a un ton assuré, un peu fanfaron, et taquine volontiers ses rivaux"
                      : "has a confident, slightly cocky tone and readily teases rivals";
            break;
    }
    if (s.sociability >= 65)
        tone += fr ? "; pose des questions et relance volontiers la conversation"
                   : "; asks questions and keeps a conversation going";
    else if (s.sociability <= 35)
        tone += fr ? "; dit peu de choses et ne lance pas la discussion" : "; says little and rarely starts a chat";
    if (s.pace >= 65)
        tone += fr ? "; répond vite et sans détour" : "; answers quickly and without detours";
    else if (s.pace <= 35)
        tone += fr ? "; prend son temps pour répondre" : "; takes their time answering";
    return tone;
}

inline std::string BackgroundFor(CoaSoul::Soul const& s, std::string const& race, std::string const& cls,
                                 std::string const& zone, bool fr)
{
    char const* activities[5] = {
        fr ? "en rendant de menus services quand l'envie lui en prend"
           : "by doing small favours for folk whenever the mood takes them",
        fr ? "en menant les tâches qu'on lui confie jusqu'au bout" : "by seeing the tasks they take on through to the end",
        fr ? "en explorant les chemins de traverse" : "by exploring the roads less travelled",
        fr ? "en achetant et revendant çà et là" : "by buying and selling here and there",
        fr ? "en cherchant de bons adversaires à défier" : "by looking for worthy opponents to challenge"};
    char const* memories[8] = {
        fr ? "Un long voyage dans les terres sauvages t'a appris à compter sur ton propre jugement."
           : "A long journey through the wilds taught you to rely on your own judgment.",
        fr ? "Un inconnu bienveillant a partagé un repas et une histoire avec toi ; tu t'en souviens encore."
           : "A kind stranger once shared a meal and a story with you; you still remember it.",
        fr ? "Une promesse tenue de justesse t'a appris que la parole donnée compte."
           : "A promise kept only just in time taught you that your word matters.",
        fr ? "Une nuit passée à observer les étoiles t'a donné le goýt des grands chemins."
           : "A night spent watching the stars gave you a taste for the open road.",
        fr ? "Une mauvaise affaire t'a rendu plus méfiant, sans t'enlever ta bonne humeur."
           : "One bad deal made you more careful without spoiling your good humour.",
        fr ? "Un vieux maître t'a enseigné à ne jamais reculer devant un défi."
           : "An old master taught you never to back down from a challenge.",
        fr ? "Tu as souvent partagé ton dernier repas, et tu ne l'as jamais regretté."
           : "You have often shared your last meal and never regretted it.",
        fr ? "Une déception oubliée t'a appris à regarder plus loin que les apparences."
           : "A disappointment long forgotten taught you to look past appearances."};
    char const* motives[5] = {
        fr ? "faire simplement ce qui lui plaît" : "to simply enjoy each day at their own pace",
        fr ? "finir ce qu'il commence" : "to finish what they start",
        fr ? "voir ce qu'il y a derrière la prochaine colline" : "to see what lies beyond the next hill",
        fr ? "faire de bonnes affaires" : "to make a fair bargain or two",
        fr ? "mettre son habileté à l'épreuve" : "to put their skill to the test"};
    std::string raceWord = race.empty() ? (fr ? "aventurier" : "adventurer") : race;
    std::string clsWord = cls.empty() ? (fr ? "voyageur" : "traveller") : cls;
    uint8_t const arch = s.archetype < CoaSoul::ARCHETYPE_COUNT ? s.archetype : CoaSoul::QUESTER;
    uint64_t z = CoaSoul::Mix(uint64_t(s.seed) ^ 0x4241434b53544f52ull);
    uint8_t const memory = uint8_t(z % 8);
    std::string out = fr ? "Tu es un " + raceWord + " " + clsWord + " qui parcourt l'Azeroth depuis des années, gagnant sa vie "
                         : "You are a " + raceWord + " " + clsWord + " who has roamed Azeroth for years, earning your keep ";
    out += std::string(activities[arch]) + ".";
    out += " " + std::string(memories[memory]);
    out += fr ? " En ce moment, tu es dans la région de " + (zone.empty() ? std::string("ces terres") : zone) +
                    " ; ton but est simplement de " + motives[arch] + "."
              : " Right now you are in " + (zone.empty() ? std::string("these lands") : zone) +
                    "; your aim is simply " + motives[arch] + ".";
    return out;
}

inline Card For(CoaSoul::Soul const& s, std::string const& race, std::string const& cls, std::string const& zone,
                bool fr)
{
    Card card;
    std::array<uint8_t, 3> const top = TopTraits(s);
    for (uint8_t i = 0; i < top.size(); ++i)
    {
        TraitPool const& pool = Pool(top[i]);
        uint8_t const band = TraitBand(TraitValue(s, top[i]));
        card.traits += (i ? ", " : "") + std::string(fr ? pool.fr[band] : pool.en[band]);
    }
    card.tone = ToneFor(s, fr);
    card.background = BackgroundFor(s, race, cls, zone, fr);
    return card;
}
}  // namespace CoaPersonality

#endif
