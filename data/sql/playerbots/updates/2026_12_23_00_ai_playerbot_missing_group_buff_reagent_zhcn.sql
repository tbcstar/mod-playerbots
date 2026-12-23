-- 补充 missing_group_buff_reagent 的 zhCN 译文（其余 5 行 text_loc4 仅为占位符链接，无需翻译）。
UPDATE `ai_playerbot_texts`
SET `text_loc4` = '我的 %group_spell 材料用完了，改为施放 %base_spell。'
WHERE `name` = 'missing_group_buff_reagent' AND (`text_loc4` IS NULL OR `text_loc4` = '');
