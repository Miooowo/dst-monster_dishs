-- hide
-- 功能(无需修改,但需要填写其他地方): 添加通用的交易升级功能
-- 必须在 `modmain` 中,启用组件动作 , 即 modimport('scripts/core_'..modid..'/callers/caller_ca.lua')
-- 此处无需做任何更改, 请到 `core_monster_dishs/data/trade.lua` 中进行填表
---@source ../../core_monster_dishs/data/trade.lua:40 
local _______see -- ctrl + 左键 点我快速跳转

local tbl = require('core_monster_dishs/data/trade')

AddReplicableComponent('monster_dishs_trader')

for tar,v in pairs(tbl.map) do
    local itm_num = 0
    for itm,v2 in pairs(v) do
        itm_num = itm_num + 1
        AddPrefabPostInit(itm,function (inst)
            if not TheWorld.ismastersim then
                return inst
            end
            if inst.components.monster_dishs_tradeable == nil then
                inst:AddComponent('monster_dishs_tradeable')
            end
        end)
    end
    AddPrefabPostInit(tar,function (inst)
        if not TheWorld.ismastersim then
            return inst
        end
        if inst.components.monster_dishs_trader == nil then
            inst:AddComponent('monster_dishs_trader')
            local need_encode = {}
            for _i = 1,itm_num do
                table.insert(need_encode,0)
            end
            inst.components.monster_dishs_trader.val = inst.components.monster_dishs_trader:encode(nil,need_encode)
        end
    end)
end