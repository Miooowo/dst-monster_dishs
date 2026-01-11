---@class replica_components
---@field event_trigger_monster_dishs replica_event_trigger_monster_dishs

---@class replica_event_trigger_monster_dishs
---@field inst ent
---@field event_name netvar
---@field type netvar
---@field trigger netvar
local event_trigger_monster_dishs = Class(
---@param self replica_event_trigger_monster_dishs
---@param inst ent
function(self, inst)
    self.inst = inst
    self.event_name = net_string(inst.GUID, "event_trigger_monster_dishs.event_name")
    self.type = net_string(inst.GUID, "event_trigger_monster_dishs.type")
    self.trigger = net_bool(inst.GUID, "event_trigger_monster_dishs.trigger",'event_trigger_monster_dishs_triggered')
end)

function event_trigger_monster_dishs:SetEventName(event_name)
    self.event_name:set(event_name)
end

function event_trigger_monster_dishs:GetEventName()
    return self.event_name:value()
end

function event_trigger_monster_dishs:SetType(type)
    self.type:set(type)
end

function event_trigger_monster_dishs:GetType()
    return self.type:value()
end

function event_trigger_monster_dishs:Trigger(value)
    return self.trigger:set(value)
end

return event_trigger_monster_dishs