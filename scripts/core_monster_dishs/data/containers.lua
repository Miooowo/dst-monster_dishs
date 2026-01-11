--[[
Author: Miooowo
Date: 2025-07-15 02:23:40
LastEditors: Miooowo
LastEditTime: 2025-07-25 15:12:59
Description: Although I rarely use github, I still registered it: https://github.com/Miooowo

Copyright (c) 2025 by Miooowo, All Rights Reserved. 
--]]
local modid = 'monster_dishs'
---@diagnostic disable: lowercase-global, undefined-global, trailing-space
---@type data_containerUI
local params = {}

-- params.new_ui = {
--     widget =
--     {
--         animbank = 'ui_chest_3x3',
--         animbuild = 'ui_chest_3x3', 
--         slotpos = {},
--         slotbg = {},
--         pos = Vector3(-340, -120, 0),
--         side_align_tip = 160,
--         buttoninfo = {
--             text = 'hit',
--             position = Vector3(0, 80*-2+10, 0),
--         },
--         dragtype_drag = 'new_ui',
--         unique = 'new_ui',
--     },
--     type = 'new_ui',
--     itemtestfn = function(container, item, slot)
--         -- if slot == nil then -- 这样设置就能让shift左键失效,还能保证giveitem能用,我也不知道原因,群佬没告诉我
--         --     return false 
--         -- end
--         -- if item:HasTag('gem') then return true end
--         -- return false
--     end
-- }

-- for y = 2, 0, -1 do
--     for x = 0, 1 do
--         table.insert(params.new_ui.widget.slotpos, Vector3(80 * (x - 2) + 130, 80 * (y - 2) + 75, 0))
--         -- table.insert(params.new_ui.widget.slotbg, { atlas="images/slotbg/.xml",image = ".tex" })
--     end
-- end
params.portable_dragonfall_furnace =
{
    widget =
    {
        slotpos =
        {
            Vector3(-37.5,   22 + 4,  0),
            Vector3( 37.5,   22 + 4,  0),
            Vector3(-37.5, -(42 + 4), 0),
            Vector3( 37.5, -(42 + 4), 0),
        },
        slotbg =
        {
            { image = "inv_slot.tex", atlas = "images/hud.xml" },
            { image = "inv_slot.tex", atlas = "images/hud.xml" },
            { image = "inv_slot.tex", atlas = "images/hud.xml" },
            { image = "inv_slot.tex", atlas = "images/hud.xml" },
        },
        animbank = "ui_dragonflyfurnace_2x2",
        animbuild = "ui_dragonflyfurnace_2x2",
        pos = Vector3(65, 0, 0),
        side_align_tip = 120,
        --[[buttoninfo =
        {
            text = STRINGS.ACTIONS.INCINERATE,
            position = Vector3(0, -100, 0),
        }
        ]]
        dragtype_drag = "dragonfallfurnace",
    },
    type = "dragonfallfurnace",
    itemtestfn = function(container, item, slot)
        if item:HasTag("icebox_valid") then
            return true
        end

        --Perishable
        if not (item:HasTag("fresh") or item:HasTag("stale") or item:HasTag("spoiled")) then
            return false
        end

        if item:HasTag("smallcreature") then
            return false
        end

        --Edible
        for k, v in pairs(FOODTYPE) do
            if item:HasTag("edible_"..v) then
                return true
            end
        end

        return false
    end,
}
params.portable_dragonfly_furnace =
{
    widget =
    {
        slotpos =
        {
            Vector3(-37.5,   32 + 4,  0),
            Vector3( 37.5,   32 + 4,  0),
            Vector3(-37.5, -(32 + 4), 0),
            Vector3( 37.5, -(32 + 4), 0),
        },
        slotbg =
        {
            { image = "inv_slot_dragonflyfurnace.tex", atlas = "images/hud2.xml" },
            { image = "inv_slot_dragonflyfurnace.tex", atlas = "images/hud2.xml" },
            { image = "inv_slot_dragonflyfurnace.tex", atlas = "images/hud2.xml" },
            { image = "inv_slot_dragonflyfurnace.tex", atlas = "images/hud2.xml" },
        },
        animbank = "ui_dragonflyfurnace_2x2",
        animbuild = "ui_dragonflyfurnace_2x2",
        pos = Vector3(200, 0, 0),
        side_align_tip = 120,
        buttoninfo =
        {
            text = STRINGS.ACTIONS.INCINERATE,
            position = Vector3(0, -100, 0),   

            fn = function(inst, doer)
                if inst.components.container ~= nil then
                    BufferedAction(doer, inst, ACTIONS.INCINERATE):Do()
                elseif inst.replica.container ~= nil and not inst.replica.container:IsBusy() then
                    SendRPCToServer(RPC.DoWidgetButtonAction, ACTIONS.INCINERATE.code, inst, ACTIONS.INCINERATE.mod_name)
                end
            end,

            validfn = function(inst)
                return inst.replica.container ~= nil and not inst.replica.container:IsEmpty()
            end,
        },
        dragtype_drag = "dragonflyfurnace",
    },
    type = "cooker",
    itemtestfn = function(container, item, slot)
        return not item:HasTag("irreplaceable")
    end,
}



return params