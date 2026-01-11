--[[
Author: Miooowo
Date: 2025-07-28 02:59:43
LastEditors: Miooowo
LastEditTime: 2025-08-11 04:07:20
Description: Although I rarely use github, I still registered it: https://github.com/Miooowo

Copyright (c) 2025 by Miooowo, All Rights Reserved. 
--]]
local log_items = {
    "driftwood_log",
    "livinglog"
}

for _, prefab in ipairs(log_items) do
    AddPrefabPostInit(prefab, function(inst)
        if not inst:HasTag("log") then
            inst:AddTag("log")
        end
    end)
end