local trade_data = require('core_monster_dishs/data/trade')

---@class replica_components
---@field monster_dishs_trader replica_monster_dishs_trader # 这个组件是为 通用交易 功能服务的 

---@class replica_monster_dishs_trader
---@field inst ent
---@field val netvar
---@field item_nums table<integer,integer>
local monster_dishs_trader = Class(
---@param self replica_monster_dishs_trader
---@param inst ent
function(self, inst)
    self.inst = inst
    self.val = net_string(inst.GUID, "monster_dishs_trader.val",'monster_dishs_trader_val_change')
    self.item_nums = {}
    self.inst:ListenForEvent('monster_dishs_trader_val_change',function (this, data)
        for i,v in ipairs(self:decode(self.val:value() or '')) do
            self.item_nums[i] = v
        end
    end)
end)

---comment
---@param encoded_str string
---@param separator '|'|nil
---@return number[]
---@nodiscard
function monster_dishs_trader:decode(encoded_str, separator)
    local parts = {}
    for part in string.gmatch(encoded_str, "[^" .. (separator or '|') .. "]+") do
        table.insert(parts, tonumber(part))
    end
    return parts
end

---comment
---@param index integer
---@param max integer|nil # 允许没有最大值
function monster_dishs_trader:IsMax(index,max)
    if max then
        return self.item_nums[index] >= max
    end
    return false
end

---获取某个物品的当前数量
---@param prefab PrefabID
---@return integer
---@nodiscard
function monster_dishs_trader:GetCurrentNum(prefab)
    local index = trade_data.map[self.inst.prefab][prefab].index
    return self.item_nums[index] or 0
end

return monster_dishs_trader