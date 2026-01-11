--[[
Author: Miooowo
Date: 2025-07-25 13:57:36
LastEditors: Miooowo
LastEditTime: 2025-07-25 13:57:44
Description: Although I rarely use github, I still registered it: https://github.com/Miooowo

Copyright (c) 2025 by Miooowo, All Rights Reserved. 
--]]
local epic_loot_items = {
    -- General Rare Items
    --"krampus_sack",                  -- 小偷背包（小偷 Krampus 掉落）
    "fossil_piece",                  -- 化石碎片（远古骷髅复原用）
    "walrushat",                     -- 高礼帽（冬季老年海象掉落）
    "walrus_tusk",                   -- 海象牙（冬季海象掉落）
    "rock_avocado_fruit_sprout",     -- 石鳄梨幼苗（远古遗迹罕见掉落）
    "hermit_cracked_pearl",         -- 裂开的珍珠（击败帝王蟹掉落）

    -- Boss Loots
    "deerclops_eyeball",             -- 独眼巨鹿眼球（冬季 Boss 独眼巨鹿掉落）
    "goose_feather",                 -- 鹅毛（春季 Boss 鸭鹅掉落）
    "dragon_scales",                 -- 鳞片（龙蝇掉落）
    "lavae_egg",                     -- 熔岩虫卵（龙蝇掉落）
    "bearger_fur",                   -- 熊皮（秋季 Boss 熊獾掉落）
    "townportaltalisman",           -- 传送护符（蚁狮掉落）
    "shadowheart",                  -- 暗影心房（击败暗影三基佬掉落）
    "thurible",                      -- 引影香炉（暗影骑士掉落）
    --"skeletonhat",                   -- 骨头头盔（织影者掉落）
    --"armorskeleton",                 -- 骨甲（织影者掉落）
    "alterguardianhat",             -- 天体之冠（天体守护者掉落）
    "alterguardianhatshard",        -- 天体冠碎片（天体守护者掉落）
    "eyemaskhat",                    -- 眼面具（恐怖之眼掉落）
    "shieldofterror",               -- 恐惧之盾（双子魔眼获得）
    "fruitflyfruit",                 -- 果蝇果（果蝇王掉落）
    "minotaurhorn",                  -- 守护者之角（远古守护者掉落）
    "malbatross_beak",              -- 邪天翁喙（邪天翁掉落）
    "royal_jelly",                   -- 皇家果冻（蜂王掉落）
    "hivehat",                       -- 蜂王头冠（蜂王掉落）
    "scraphat",                      -- 日蚀头盔（破碎日行者掉落）
    "scrap_monoclehat",             -- 日蚀单片眼镜（破碎日行者掉落）
    "shroom_skin",                   -- 蘑菇皮（毒菌蟾蜍掉落）
    "boat_bumper_crabking_kit",     -- 帝王蟹船头（帝王蟹掉落）
    "klaussackkey",                  -- 麋鹿茸（克劳斯掉落）
    "lunar_seed",                    -- 天体种子（天体双子掉落）

    "portable_dragonfly_furnace",
    "portable_dragonfall_furnace",  --两个便携炉，防止误烧毁
}

for _, prefab in ipairs(epic_loot_items) do
    AddPrefabPostInit(prefab, function(inst)
        if not inst:HasTag("epicloot") then
            inst:AddTag("epicloot")
        end
    end)
end
