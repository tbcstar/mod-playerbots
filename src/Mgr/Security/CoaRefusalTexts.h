/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#ifndef PLAYERBOTS_COAREFUSALTEXTS_H
#define PLAYERBOTS_COAREFUSALTEXTS_H

#include <cstddef>
#include <cstdint>
#include <string>

// What a bot whispers when it refuses a player (PlayerbotSecurity::CheckLevelFor), in the language of the other bot
// texts (PlayerbotTextMgr::GetLocalePriority, AiPlayerbot.BotTextLocale): English, French, German and Chinese; any
// other language gets the English line. No game state, for the test.
namespace CoaRefusalTexts
{
    enum class Refusal : std::uint8_t
    {
        Busy,
        Later,
        LowLevel,
        GearScore,
        NotYours,
        IsBot,
        Opposing,
        Dead,
        Invite,
        Far,
        FullGroup,
        IsLeader,
        InGroupWith,
        InGroup,
        QueueBg,
        QueueLfg,
        Cannot
    };

    struct Lines
    {
        Refusal refusal;
        char const* en;
        char const* fr;
        char const* de;
        char const* zh;
    };

    // One row per refusal, in the order of the enum.
    inline constexpr Lines LINES[] = {
        {Refusal::Busy,
         "I'm kind of busy now",
         "Je n'ai pas le temps, l\xc3\xa0",
         "Ich habe gerade keine Zeit",
         "我现在有点忙"},
        {Refusal::Later,
         "I'll do it later",
         "Je le ferai plus tard",
         "Das mache ich sp\xc3\xa4ter",
         "我回头再做"},
        {Refusal::LowLevel,
         "You are too low level: ",
         "Ton niveau est trop bas : ",
         "Deine Stufe ist zu niedrig: ",
         "你的等级太低了："},
        {Refusal::GearScore,
         "Your gearscore is too low: ",
         "Ton gearscore est trop bas : ",
         "Dein Gearscore ist zu niedrig: ",
         "你的装备评分太低了："},
        {Refusal::NotYours,
         "I have a master already",
         "J'ai d\xc3\xa9j\xc3\xa0 un ma\xc3\xaetre",
         "Ich habe schon einen Meister",
         "我已经有主人了"},
        {Refusal::IsBot,
         "You are a bot",
         "Tu es un bot",
         "Du bist ein Bot",
         "你是机器人"},
        {Refusal::Opposing,
         "You are the enemy",
         "Nous ne sommes pas du m\xc3\xaame camp",
         "Wir stehen nicht auf derselben Seite",
         "我们是敌对阵营"},
        {Refusal::Dead,
         "I'm dead. Will do it later",
         "Je suis \xc3\xa0 terre. Plus tard",
         "Ich bin tot. Sp\xc3\xa4ter",
         "我已经死了，回头再做"},
        {Refusal::Invite,
         "Invite me to your group first",
         "Invite-moi d'abord dans ton groupe",
         "Lade mich zuerst in deine Gruppe ein",
         "先把我组进队伍吧"},
        {Refusal::Far,
         "You must be closer to invite me to your group. I am in ",
         "Rapproche-toi pour m'inviter dans ton groupe. Je suis ici : ",
         "Komm n\xc3\xa4her, um mich in deine Gruppe einzuladen. Ich bin hier: ",
         "你得离我更近一些才能把我组进队伍。我在"},
        {Refusal::FullGroup,
         "I am in a full group. Will do it later",
         "Mon groupe est complet. Plus tard",
         "Meine Gruppe ist voll. Sp\xc3\xa4ter",
         "我的队伍已满，回头再做"},
        {Refusal::IsLeader,
         "I am currently leading a group. I can invite you if you want.",
         "Je dirige d\xc3\xa9j\xc3\xa0 un groupe. Je peux t'inviter si tu veux.",
         "Ich leite gerade eine Gruppe. Wenn du willst, lade ich dich ein.",
         "我正带着一支队伍。如果你愿意，我可以邀请你。"},
        {Refusal::InGroupWith,
         "I am in a group with <leader>. You can ask him for invite.",
         "Je suis dans le groupe de <leader>. Demande-lui une invitation.",
         "Ich bin in der Gruppe von <leader>. Du kannst dort nach einer Einladung fragen.",
         "我和 <leader> 在同一支队伍里。你可以找他邀请你。"},
        {Refusal::InGroup,
         "I am in a group with someone else. You can ask him for invite.",
         "Je suis d\xc3\xa9j\xc3\xa0 dans un autre groupe. Demande une invitation \xc3\xa0 son chef.",
         "Ich bin schon in einer anderen Gruppe. Du kannst dort nach einer Einladung fragen.",
         "我和别人在同一支队伍里。你可以找他邀请你。"},
        {Refusal::QueueBg,
         "I am in a queue for BG. Will do it later",
         "Je suis en file pour un champ de bataille. Plus tard",
         "Ich bin in der Warteschlange f\xc3\xbcr ein Schlachtfeld. Sp\xc3\xa4ter",
         "我正在排战场，回头再做"},
        {Refusal::QueueLfg,
         "I am in a queue for dungeon. Will do it later",
         "Je suis en file pour un donjon. Plus tard",
         "Ich bin in der Warteschlange f\xc3\xbcr einen Dungeon. Sp\xc3\xa4ter",
         "我正在排副本，回头再做"},
        {Refusal::Cannot,
         "I can't do that",
         "Je ne peux pas faire \xc3\xa7""a",
         "Das kann ich nicht",
         "我做不到"},
    };

    inline constexpr std::uint32_t FRENCH = 2;   // the core's LOCALE_frFR
    inline constexpr std::uint32_t GERMAN = 3;   // the core's LOCALE_deDE
    inline constexpr std::uint32_t CHINESE = 4;  // the core's LOCALE_zhCN

    inline char const* Text(Refusal refusal, std::uint32_t locale)
    {
        Lines const& lines = LINES[static_cast<std::size_t>(refusal)];
        return locale == FRENCH    ? lines.fr
             : locale == GERMAN    ? lines.de
             : locale == CHINESE   ? lines.zh
                                   : lines.en;
    }

    // InGroupWith, with the name of the group's leader.
    inline std::string InGroupWith(std::string const& leader, std::uint32_t locale)
    {
        std::string text = Text(Refusal::InGroupWith, locale);
        std::string const mark = "<leader>";
        return text.replace(text.find(mark), mark.size(), leader);
    }
}

#endif
