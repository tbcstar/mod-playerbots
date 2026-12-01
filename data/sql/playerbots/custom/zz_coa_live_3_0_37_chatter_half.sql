-- 本地补丁（非上游文件，2026-12-01）：继续保持“聊天减半”的频次。
-- 背景：上游 zz_coa_live_3_0_36.sql 又会 DELETE 并重灌全部 live 规则（3.4 新增 4 个情境，共 155 条），
--       而文件名排在 zz_coa_live_3_0_35_chatter_half.sql 之后，因此 3_0_36 一旦执行，
--       旧文件写下的减半值会被整表重灌冲回上游原值。
-- 做法：本文件按文件名排在 3_0_36 之后（DBUpdater 按文件名顺序执行 custom/ 下的文件），
--       在 3_0_36 重灌后再把同一批 situation 的 chance_pct / scope_per_10min 减半。
-- 内容与 zz_coa_live_3_0_35_chatter_half.sql 的 22 条逐字节相同（guild_loot 照旧不处理：3.3.1 让它保持 0）；
--       已核对：这 22 个 situation 在 3_0_34 / 3_0_35 / 3_0_36 里的 chance_pct 与 scope_per_10min 完全一致，
--       所以原值守卫仍然匹配。每条都带原值守卫，重复执行是空操作；上游以后若再调整这些值，
--       守卫不匹配则本条自动跳过，不会写坏数据。
-- 只改 playerbots_coa_live_rules 的这两列，不碰 lines / intents / slang，也不碰其它表。

UPDATE `playerbots_coa_live_rules` SET `chance_pct` = 12, `scope_per_10min` = 3 WHERE `situation` = 'greet_pass' AND `chance_pct` = 25 AND `scope_per_10min` = 6;
UPDATE `playerbots_coa_live_rules` SET `chance_pct` = 20, `scope_per_10min` = 3 WHERE `situation` = 'levelup_seen' AND `chance_pct` = 40 AND `scope_per_10min` = 6;
UPDATE `playerbots_coa_live_rules` SET `chance_pct` = 30, `scope_per_10min` = 3 WHERE `situation` = 'levelup_self' AND `chance_pct` = 60 AND `scope_per_10min` = 6;
UPDATE `playerbots_coa_live_rules` SET `chance_pct` = 35, `scope_per_10min` = 3 WHERE `situation` = 'duel_won' AND `chance_pct` = 70 AND `scope_per_10min` = 6;
UPDATE `playerbots_coa_live_rules` SET `chance_pct` = 35, `scope_per_10min` = 3 WHERE `situation` = 'duel_lost' AND `chance_pct` = 70 AND `scope_per_10min` = 6;
UPDATE `playerbots_coa_live_rules` SET `chance_pct` = 17, `scope_per_10min` = 3 WHERE `situation` = 'buff_received' AND `chance_pct` = 35 AND `scope_per_10min` = 6;
UPDATE `playerbots_coa_live_rules` SET `chance_pct` = 40, `scope_per_10min` = 3 WHERE `situation` = 'rez_received' AND `chance_pct` = 80 AND `scope_per_10min` = 6;
UPDATE `playerbots_coa_live_rules` SET `chance_pct` = 15, `scope_per_10min` = 3 WHERE `situation` = 'boss_pull' AND `chance_pct` = 30 AND `scope_per_10min` = 6;
UPDATE `playerbots_coa_live_rules` SET `chance_pct` = 5, `scope_per_10min` = 2 WHERE `situation` = 'inn_idle' AND `chance_pct` = 10 AND `scope_per_10min` = 4;
UPDATE `playerbots_coa_live_rules` SET `chance_pct` = 2, `scope_per_10min` = 2 WHERE `situation` = 'city_idle' AND `chance_pct` = 5 AND `scope_per_10min` = 4;
UPDATE `playerbots_coa_live_rules` SET `chance_pct` = 5, `scope_per_10min` = 2 WHERE `situation` = 'general_chat' AND `chance_pct` = 10 AND `scope_per_10min` = 5;
UPDATE `playerbots_coa_live_rules` SET `chance_pct` = 5, `scope_per_10min` = 2 WHERE `situation` = 'trade_wts' AND `chance_pct` = 10 AND `scope_per_10min` = 4;
UPDATE `playerbots_coa_live_rules` SET `chance_pct` = 4, `scope_per_10min` = 2 WHERE `situation` = 'trade_wtb' AND `chance_pct` = 8 AND `scope_per_10min` = 4;
UPDATE `playerbots_coa_live_rules` SET `chance_pct` = 2, `scope_per_10min` = 1 WHERE `situation` = 'trade_chat' AND `chance_pct` = 5 AND `scope_per_10min` = 3;
UPDATE `playerbots_coa_live_rules` SET `chance_pct` = 4, `scope_per_10min` = 2 WHERE `situation` = 'lfg_lfm' AND `chance_pct` = 8 AND `scope_per_10min` = 4;
UPDATE `playerbots_coa_live_rules` SET `chance_pct` = 3, `scope_per_10min` = 2 WHERE `situation` = 'lfg_lfg' AND `chance_pct` = 6 AND `scope_per_10min` = 4;
UPDATE `playerbots_coa_live_rules` SET `chance_pct` = 17, `scope_per_10min` = 4 WHERE `situation` = 'guild_login' AND `chance_pct` = 35 AND `scope_per_10min` = 8;
UPDATE `playerbots_coa_live_rules` SET `chance_pct` = 15, `scope_per_10min` = 4 WHERE `situation` = 'guild_self_login' AND `chance_pct` = 30 AND `scope_per_10min` = 8;
UPDATE `playerbots_coa_live_rules` SET `chance_pct` = 25, `scope_per_10min` = 4 WHERE `situation` = 'guild_levelup' AND `chance_pct` = 50 AND `scope_per_10min` = 8;
UPDATE `playerbots_coa_live_rules` SET `chance_pct` = 20, `scope_per_10min` = 4 WHERE `situation` = 'guild_self_loot' AND `chance_pct` = 40 AND `scope_per_10min` = 8;
UPDATE `playerbots_coa_live_rules` SET `chance_pct` = 2, `scope_per_10min` = 1 WHERE `situation` = 'guild_idle' AND `chance_pct` = 5 AND `scope_per_10min` = 3;
UPDATE `playerbots_coa_live_rules` SET `chance_pct` = 20, `scope_per_10min` = 4 WHERE `situation` = 'guild_logout' AND `chance_pct` = 40 AND `scope_per_10min` = 8;
