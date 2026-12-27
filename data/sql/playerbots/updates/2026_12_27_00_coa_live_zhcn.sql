-- 上游 2026_12_24_00_coa_dungeon_limit_text.sql 与 2026_12_23_00_coa_stat_weights.sql 只写了法文和德文，这里补 zhCN 的 text_loc4。
-- 可重放：只在 text_loc4 为空时写入，重复执行结果一致。
UPDATE `ai_playerbot_texts`
SET `text_loc4` = '我进不去：这一小时我已经进了太多次副本了。'
WHERE `name` = 'coa_dungeon_limit' AND (`text_loc4` IS NULL OR `text_loc4` = '');

UPDATE `ai_playerbot_texts`
SET `text_loc4` = CASE `name`
    WHEN 'coa_weights_show' THEN '我的属性权重：%list（* 表示你设的）。'
    WHEN 'coa_weights_off' THEN '本服务器已关闭设置属性权重。'
    WHEN 'coa_weights_unknown' THEN '我不知道属性「%stat」。我知道的是：%list。'
    WHEN 'coa_weights_value' THEN '给 %stat 一个 %min 到 %max 之间的数值，或者「reset」。例如：weights int 1.4 hit 0.9'
    WHEN 'coa_weights_reset' THEN '已改回我这套天赋的常用权重。'
    WHEN 'coa_weights_set' THEN '之后我就按这些权重来判断这套天赋的装备了。'
    WHEN 'coa_weights_notyours' THEN '只有我自己的玩家能设置我的属性权重。'
END
WHERE `name` IN ('coa_weights_show', 'coa_weights_off', 'coa_weights_unknown', 'coa_weights_value', 'coa_weights_reset', 'coa_weights_set', 'coa_weights_notyours') AND (`text_loc4` IS NULL OR `text_loc4` = '');
