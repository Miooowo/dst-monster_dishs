---@class components
---@field monster_dishs_tradeable component_monster_dishs_tradeable

---@class component_monster_dishs_tradeable
---@field inst ent
local monster_dishs_tradeable = Class(
---@param self component_monster_dishs_tradeable
---@param inst ent
function(self, inst)
    self.inst = inst
end,
nil,
{
})

return monster_dishs_tradeable