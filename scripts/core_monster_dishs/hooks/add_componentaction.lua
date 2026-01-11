--[[
Author: Miooowo
Date: 2025-07-27 13:03:22
LastEditors: Miooowo
LastEditTime: 2025-07-28 15:02:51
Description: Although I rarely use github, I still registered it: https://github.com/Miooowo

Copyright (c) 2025 by Miooowo, All Rights Reserved. 
--]]
if not TUNING.CYCASQOL_UPDATE then
    AddComponentAction("USEITEM", "preservative", function(inst, doer, target, actions, right)
        if (target:HasTag("preparedfood") or target.components.perishable) and not target:HasTag("frozen") 
                and inst.prefab == "saltrock" then
            table.insert(actions, ACTIONS.APPLYPRESERVATIVE)
        end
    end)
    ACTIONS.APPLYPRESERVATIVE.fn = function(act)
        if act.target ~= nil and act.invobject ~= nil and act.invobject.components.preservative ~= nil
                and act.target.components.health == nil
                --and (act.target:HasTag("fresh") or act.target:HasTag("stale") or act.target:HasTag("spoiled"))
                and (act.target:HasTag("preparedfood") or act.target:HasTag("spicedfood") or act.target:HasTag("cookable")
                or act.target.components.perishable)
                and not act.target:HasTag("deployable") then

            act.target.components.perishable:SetPercent(act.target.components.perishable:GetPercent() + (
                    act.invobject.components.preservative.divide_effect_by_stack_size and
                    act.target.components.stackable and
                    act.invobject.components.preservative.percent_increase / act.target.components.stackable.stacksize or
                    act.invobject.components.preservative.percent_increase
                )
            )

            local used_preservative = act.doer.components.inventory:RemoveItem(act.invobject)
            if used_preservative ~= nil then
                used_preservative:Remove()
                return true
            else
                return false
            end
        else
            return false
        end
    end
end
AddComponentAction("USEITEM", "incinerator", function(inst, doer, target, actions, right)
    if right and not (doer ~= nil and doer:HasTag("player")) then
        table.insert(actions, ACTIONS.INCINERATE)
    end
end)
