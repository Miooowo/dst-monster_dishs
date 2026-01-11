--[[
Author: Miooowo
Date: 2025-07-15 02:23:40
LastEditors: Miooowo
LastEditTime: 2025-07-23 02:19:17
Description: Although I rarely use github, I still registered it: https://github.com/Miooowo

Copyright (c) 2025 by Miooowo, All Rights Reserved. 
--]]
local seg_time = 30
local total_day_time = seg_time*16
local fiveday = total_day_time * 5
TUNING.MOD_MONSTER_DISHS = {
    ---@type table<PrefabID,{type: 'finiteuses'|'armor'|'fueled', repair_percent: table<PrefabID,number>, cantequip_whennodurability: boolean|nil, autounequip_whennodurability: boolean|nil}>
    REPAIR_COMMON = { -- 官方的三个组件的修理, finiteuses armor fueled, 给一堆物品时, 尽可能多的消耗物品来修理
        -- spear = {
        --     type = 'finiteuses', -- 组件ID
        --     repair_percent = { -- 键为物品prefabID, 值为修理百分比
        --         flint = .2,
        --     },
        --     cantequip_whennodurability = false, -- 是否在耐久用尽时不允许装备,如果你得物品在耐久耗尽时,就直接被移除了,这个就不用填了,只有在耐久用尽,要保留物品时才填这个
        --     autounequip_whennodurability = false, -- 是否在耐久用尽时自动卸下到库存中
        -- },
    },
    BUFF_EYEBALLVISION_DURATION = fiveday,
    BUFF_PUSHEART_EGG_DURATION = total_day_time * 3,
    BUFF_SPICY_LAVAEGG_DURATION = fiveday,
    BUFF_FIRENETTLE_TOXIN_DURATION = seg_time * 2 --60
}