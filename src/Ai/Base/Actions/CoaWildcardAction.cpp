/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "CoaWildcardAction.h"

#include "CoaWildcard.h"
#include "Event.h"
#include "Playerbots.h"
#include "RandomPlayerbotMgr.h"

#include <mutex>
#include <sstream>
#include <unordered_set>

bool CoaWildcardAction::Execute(Event event)
{
    if (!IsWildcardRealm() || !IsWildcardHeroBot(bot))
    {
        // Said once a bot, so that an add-on asking every bot does not flood its player.
        static std::mutex lock;
        static std::unordered_set<ObjectGuid::LowType> told;
        bool first = false;
        {
            std::lock_guard<std::mutex> guard(lock);
            first = told.insert(bot->GetGUID().GetCounter()).second;
        }
        if (first)  // told after the lock (issue #3: a lock held while sending)
            botAI->TellMaster(IsWildcardRealm() ? "你不是百变英雄。" : "这里不是百变英雄服务器。");
        return true;
    }

    std::istringstream in(event.getParam());
    std::string word, value;
    in >> word >> value;

    if (word == "redraft")
    {
        if (!sRandomPlayerbotMgr.IsRandomBot(bot))
        {
            botAI->TellMaster("只有随机机器人会重新抽取流派：小号会保留其主人的抽取结果。");
            return true;
        }
        if (bot->IsInCombat())
        {
            botAI->TellMaster("战斗中无法执行。");
            return true;
        }
        RedraftWildcardBot(bot);
    }
    else if (word == "role")
    {
        CoaRole role;
        if (value == "tank")
            role = CoaRole::Tank;
        else if (value == "heal" || value == "healer")
            role = CoaRole::Heal;
        else if (value == "dps" || value == "damage")
            role = CoaRole::Dps;
        else
        {
            botAI->TellMaster("用法：wildcard role <tank|heal|dps>");
            return true;
        }

        std::string error;
        if (!SetWildcardRole(bot, role, true, error))
        {
            botAI->TellMaster(std::string("百变英雄 ") + WildcardRoleName(role) + "：" + error);
            return true;
        }
        botAI->ResetStrategies();
    }
    else if (!word.empty() && word != "?")
    {
        botAI->TellMaster("用法：wildcard [role <tank|heal|dps>|redraft]");
        return true;
    }

    for (std::string const& line : DescribeWildcard(bot))
        botAI->TellMaster(line);
    return true;
}
