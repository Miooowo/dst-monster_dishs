--[[
Author: Miooowo
Date: 2025-07-26 05:05:22
LastEditors: Miooowo
LastEditTime: 2025-07-26 05:05:42
Description: Although I rarely use github, I still registered it: https://github.com/Miooowo

Copyright (c) 2025 by Miooowo, All Rights Reserved. 
--]]
local modid = "monster_dishs"
local lootchance = TUNING[string.upper("CONFIG_" .. modid .. "_epicdish_masterfood")] and 10 or 1

-----------------------------
-- 通用函数：添加掉落物列表
local function AddLoot(prefabname, lootlist)
    AddPrefabPostInit(prefabname, function(inst)
        if not TheWorld.ismastersim then
            return
        end
        local dropper = inst.components.lootdropper
        if dropper ~= nil then
            for _, loot in ipairs(lootlist) do
                -- loot[1] = prefab 名称, loot[2] = 基础掉率
                dropper:AddChanceLoot(loot[1], loot[2] * lootchance)
            end
        end
    end)
end

-----------------------------
-- 生物及其对应掉落列表
AddLoot("dragonfly", {
    { "spicy_lavaegg", 0.01 }, { "portable_dragonfly_furnace", 0.001 },
})

AddLoot("lavae", {
    { "spicy_lavaegg", 0.001 }, { "portable_dragonfly_furnace", 0.0001 },
})

AddLoot("deerclops", {
    { "eyebudding", 0.01 }, { "eyescream", 0.001 },
})
--[[
AddLoot("glommer", {
    { "pusheart_egg", 0.001 },
})

AddLoot("slurtle", {
    { "pusheart_egg", 0.005 },
})

AddLoot("sharkboi", {   --大冰鲨
    { "surstromming", 0.001 },
})

AddLoot("malbatross", { --邪天翁
    { "surstromming", 0.001 },
})
]]