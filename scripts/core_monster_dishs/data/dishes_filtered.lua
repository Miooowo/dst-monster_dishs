--[[
Author: Miooowo
Date: 2025-08-03 02:46:18
LastEditors: Miooowo
LastEditTime: 2025-08-03 02:46:40
Description: Although I rarely use github, I still registered it: https://github.com/Miooowo

Copyright (c) 2025 by Miooowo, All Rights Reserved. 
--]]
local alldishes = require("core_monster_dishs/data/dishes")
local data = {}

for k, v in pairs(alldishes) do
    if v.require_tuning then
        -- 料理定义里写了 require_tuning，就检查 TUNING 里的值
        if TUNING[v.require_tuning] then
            data[k] = v
        end
    else
        -- 没写 require_tuning，直接启用
        data[k] = v
    end
end

return data
