// CoA 3.3.2: a bot of the group says why it does not follow the player's quest (CoaQuestNoticeRules.h). Quests of the
// CoA world DB: Vile Familiars 792 (min level 2), Burning Blade Medallion 794 (after 792).
#include "CoaQuestNoticeRules.h"

#include <cassert>

using namespace CoaQuestNoticeRules;

int main()
{
    // The causes, from CoaAltAddon::StateOf.
    assert(Cause("level", "2-0", "", 1) == "需要 2 级");
    assert(Cause("level", "5-10", "", 12) == "等级过高（上限 10）");
    assert(Cause("level", "5-10", "", 3) == "需要 5 级");
    assert(Cause("missing_prev", "792", "Vile Familiars", 2) == "需要先完成【Vile Familiars】");
    assert(Cause("missing_prev", "", "", 2) == "需要先做前置任务");
    assert(Cause("done", "", "", 5) == "已经做过");
    assert(Cause("class_race", "", "", 5) == "职业或种族不符");
    assert(Cause("skill", "182:50", "Herbalism 50", 5) == "需要 Herbalism 50");
    assert(Cause("reputation", "76", "Orgrimmar", 5) == "需要 Orgrimmar 声望");
    assert(Cause("exclusive", "1499", "Vile Familiars", 5) == "改接了【Vile Familiars】");
    assert(Cause("log_full", "", "", 5) == "任务日志已满");
    assert(Cause("bags_full", "", "", 5) == "背包已满");
    assert(Cause("can_take", "", "", 5) == "没有去接");
    assert(Cause("other", "", "", 5) == "接不了");
    assert(FirstId("792,794") == 792 && FirstId("") == 0 && FirstId("x") == 0);

    // One line for the group.
    Bots const two = { { "Alisha", "需要 2 级" }, { "Borin", "需要先完成【Vile Familiars】" } };
    assert(Line("Burning Blade Medallion", false, two) ==
           "不接任务【Burning Blade Medallion】：Alisha（需要 2 级）、Borin（需要先完成【Vile Familiars】）");
    assert(Line("Vile Familiars", true, { { "Alisha", "需要 2 级" } }) ==
           "不交任务【Vile Familiars】：Alisha（从没接过：需要 2 级）");
    // Too long for the middle of the screen: a short line there.
    Bots four = two;
    four.emplace_back("Corwin", "需要先完成【Vile Familiars】");
    four.emplace_back("Dalia", "任务日志已满");
    assert(Notice("Burning Blade Medallion", false, two).size() <= NOTICE_MAX_CHARS);
    assert(Notice("Burning Blade Medallion", false, four) == "不接任务【Burning Blade Medallion】：4 个机器人，详见聊天频道");

    // Gathered for a second, once per bot and quest.
    Batcher batcher;
    assert(batcher.Add(1, 794, false, "Burning Blade Medallion", 10, "Alisha", "需要 2 级", 1000));
    assert(batcher.Add(1, 794, false, "Burning Blade Medallion", 11, "Borin", "需要先完成【Vile Familiars】", 1400));
    assert(!batcher.Add(1, 794, false, "Burning Blade Medallion", 10, "Alisha", "需要 2 级", 1500));  // said already
    assert(batcher.Due(1999).empty());
    std::vector<Batch> due = batcher.Due(2000);
    assert(due.size() == 1 && due[0].bots.size() == 2 && due[0].player == 1 && due[0].quest == 794 && !due[0].turnIn);
    assert(batcher.Empty());
    // Never again for that quest, even later; the hand-in is another notice; another player's group its own.
    assert(!batcher.Add(1, 794, false, "Burning Blade Medallion", 10, "Alisha", "需要 2 级", 9000));
    assert(batcher.Add(1, 794, true, "Burning Blade Medallion", 10, "Alisha", "需要 2 级", 9000));
    assert(batcher.Add(2, 794, false, "Burning Blade Medallion", 20, "Eldra", "任务日志已满", 9000));
    assert(batcher.Due(10000).size() == 2);
    return 0;
}
