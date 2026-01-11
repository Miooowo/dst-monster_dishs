--local sugar = SUGAR_monster_dishs
--[[
PrefabFiles = {
	'furnacelight',
	--'monster_dishs_module_dishes',
	-- 'monster_dishs_module_particle',

}
]]
local function onworkfinished(inst)
    if inst.components.lootdropper then
     inst.components.lootdropper:DropLoot()
    end
    local fx = SpawnPrefab("collapse_big")
    fx.Transform:SetPosition(inst.Transform:GetWorldPosition())
    fx:SetMaterial("metal")
    inst:Remove()
end

local function onworked(inst)
    if inst._task2 ~= nil then
        inst._task2:Cancel()
        inst._task2 = nil

		if not inst:IsAsleep() then
			inst.SoundEmitter:PlaySound("dontstarve/common/together/dragonfly_furnace/fire_LP", "loop")
		end

        if inst._task1 ~= nil then
            inst._task1:Cancel()
            inst._task1 = nil
        end
    end
    --inst.AnimState:PlayAnimation("hi_hit")
    --inst.AnimState:PushAnimation("hi")

    if inst.components.container ~= nil then
        inst.components.container:DropEverything()
        inst.components.container:Close()
    end
end
local function _CanBeOpened(inst)
    inst.components.container.canbeopened = true
end
--GLOBAL.AddWoodCharcoalMapping("log", 3)
local function OnIncinerateItems(inst)
    --inst.AnimState:PlayAnimation("incinerate")
    --inst.AnimState:PushAnimation("hi", true)

    inst.SoundEmitter:PlaySound("qol1/dragonfly_furnace/incinerate")

    inst.components.container:Close()
    inst.components.container.canbeopened = false

    local container = inst.components.container
    local slot_items = container.slots
    -- 抄自龙鳞火炉烤熟生食
    for k, item in pairs(slot_items) do
        if item ~= nil then
            local woodmap = TheWorld.wood_to_charcoal_map or {}
            local stacksize = (item.components.stackable and item.components.stackable:StackSize()) or 1

            if item:HasTag("cookable") then
                local prod = _CookItem(item.components.cookable)
                if prod and prod.components.stackable ~= nil and stacksize > 1 then
                    prod.components.stackable:SetStackSize(stacksize)
                end
                item:Remove()
                container:GiveItem(prod, k)

            elseif woodmap[item.prefab] or item:HasTag("wood") then
                -- 优先使用 woodmap 指定的数量，否则每单位默认 1 个木炭
                local charcoal_per = woodmap[item.prefab] or 1
                local count = charcoal_per * stacksize
                local charcoal = SpawnPrefab("charcoal")
                if charcoal and charcoal.components.stackable ~= nil and count > 1 then
                    charcoal.components.stackable:SetStackSize(count)
                end
                item:Remove()
                container:GiveItem(charcoal, k)

            -- 其他 → 不销毁 → 生成灰烬
            elseif item.components.temperature == nil and not item:HasTag("indestructible") 
                    and not item:HasTag("irreplaceable") and not item:HasTag("epicloot") then
                if item.components.explosive == nil then
                    local ash = SpawnPrefab("ash")
                    if ash and ash.components.stackable ~= nil and stacksize > 1 then
                        ash.components.stackable:SetStackSize(stacksize)
                    end
                    item:Remove()
                    container:GiveItem(ash, k)
                end
            end
            
            --如果具有温度组件则加热至最高温
            if item.components.temperature ~= nil then
                item.components.temperature:SetTemperature(item.components.temperature:GetMax())
            end
        end
    end

    local time = inst.AnimState:GetCurrentAnimationLength() - inst.AnimState:GetCurrentAnimationTime() + FRAMES

    inst:DoTaskInTime(time, _CanBeOpened)
end

local function ShouldIncinerateItem(inst, item)
    local incinerate = false

    --print("[🔥检查摧毁] 当前物品:", item.prefab or tostring(item))

    -- 打印所有标签
    --[[
    if item.tags then
        print("[标签] " .. item.prefab .. ":")
        for tag, _ in pairs(item.tags) do
            print("  - " .. tag)
        end
    else
        print("[标签] 无标签")
    end
    ]]
    if item:HasTag("epicloot") then
        --print("[✅] " .. item.prefab .. " 有 epicloot 标签，跳过焚烧")
        incinerate = false
    elseif item:HasTag("irreplaceable") then
        --print("[✅] " .. item.prefab .. " 是不可替代物品，跳过焚烧")
        incinerate = false
    elseif item:HasTag("cookable") then
        --print("[✅] " .. item.prefab .. " 是可烤制物品，跳过焚烧")
        incinerate = false
    elseif item:HasTag("log") then
        --print("[✅] " .. item.prefab .. " 是木头类，跳过焚烧")
        incinerate = false
    elseif item:HasTag("heatrock") then
        --print("[✅] " .. item.prefab .. " 是暖石，跳过焚烧")
        incinerate = false
    elseif item:HasTag('ashes') then
        --print("[✅] " .. item.prefab .. " 不是我喜欢的灰烬，直接摧毁！")
        incinerate = true
    elseif item.components.container ~= nil and not item.components.container:IsEmpty() then
        --print("[✅] " .. item.prefab .. " 是容器且不为空，跳过焚烧")
        incinerate = false
    else
        --print("[⚠️] " .. item.prefab .. " 会被焚烧！")
    end
    
    return incinerate
end
-- 抄自龙鳞火炉烤熟生食
function _CookItem(cookableItem)
    if cookableItem.product ~= nil then
        local prod = GLOBAL.SpawnPrefab(
            type(cookableItem.product) ~= "function" and
            cookableItem.product
        )
        if prod ~= nil then
            if cookableItem.inst.components.perishable ~= nil and
                prod.components.perishable ~= nil and
                not cookableItem.inst:HasTag("smallcreature") then
                local new_percent = 1 - (1 - cookableItem.inst.components.perishable:GetPercent()) * .5
                prod.components.perishable:SetPercent(new_percent)
            end
            return prod
        end
    end
end
-- 便携火炉
AddPrefabPostInit('portable_dragonfly_furnace',function (inst)

    inst.entity:AddSoundEmitter()

    --cooker (from cooker component) added to pristine state for optimization
    inst:AddTag("cooker")

    --熔炉
    inst:AddTag("furnace")

    --HASHEATER (from heater component) added to pristine state for optimization
    inst:AddTag("HASHEATER")

    if not TheWorld.ismastersim then
        return inst
    end

    if inst.components.edible then
        inst:RemoveComponent("edible")
    end
    if inst.components.stackable then
        inst:RemoveComponent("stackable")
    end
    if inst.components.burnable then
        inst:RemoveComponent("burnable")
    end

    ----------------------------------
    if inst.components.workable == nil then
        inst:AddComponent("workable")
        inst.components.workable:SetWorkAction(ACTIONS.HAMMER)
        inst.components.workable:SetWorkLeft(6)
        inst.components.workable:SetOnFinishCallback(onworkfinished)
        inst.components.workable:SetOnWorkCallback(onworked)
    end
    if inst.components.lootdropper == nil then
        inst:AddComponent("lootdropper")
        inst.components.lootdropper:SetLoot({ "redgem", "charcoal", "dragon_scales" })
        inst.components.lootdropper:AddChanceLoot("dragon_scales", .01)
        inst.components.lootdropper:AddChanceLoot("ash", .5)
        inst.components.lootdropper:AddChanceLoot("ash", .1)
    end

    ----------------------------------
    if inst.components.cooker == nil then
        inst:AddComponent("cooker")
        --inst:AddTag("cooker")
    end

    if inst.components.heater == nil then
        inst:AddComponent("heater")
        --inst:AddTag("HASHEATER")
		inst.components.heater.carriedheat = 70
        inst.components.heater.heat = 90
        --inst.components.heater:SetThermics(true, false)
    end

    -----------------------
    inst:AddComponent("container")
    inst.components.container:WidgetSetup("portable_dragonfly_furnace")
    --inst.components.container.skipclosesnd = true
    --inst.components.container.skipopensnd = true
    --inst.components.container.droponopen = true
    

    -----------------------
    inst:AddComponent("incinerator")
    inst.components.incinerator:SetOnIncinerateFn(OnIncinerateItems)
    inst.components.incinerator:SetShouldIncinerateItemFn(ShouldIncinerateItem)

    -----------------------
    -- 创建灯光实体
    inst._light = SpawnPrefab("furnacelight")

    -- 监听位置变化，移动 light 位置（也可跟随角色）
    local function OnOwnerChange(inst)
        local owner = inst.components.inventoryitem and inst.components.inventoryitem.owner
        if owner ~= nil then
            inst._light.entity:SetParent(owner.entity)
            inst._light:ReturnToScene()
        else
            inst._light.entity:SetParent(inst.entity)
            --inst._light:RemoveFromScene()
        end
    end

    inst._onownerchange = function() OnOwnerChange(inst) end
    inst:ListenForEvent("onputininventory", inst._onownerchange)
    inst:ListenForEvent("ondropped", inst._onownerchange)

    -- 清理灯光实体函数
    local function KillLight(inst)
        if inst._light ~= nil then
            inst._light:Remove()
            inst._light = nil
        end
    end

    -- 监听物品被移除（被吃掉、摧毁等情况）
    inst:ListenForEvent("onremove", KillLight)
    -- 控制亮度（你可以自己控制发光条件）
    --inst._light.Light:SetIntensity(0.5) -- 或者动态调节
    inst._light.Light:Enable(true)
    
end)

local function onopen(inst)
    --inst.AnimState:PlayAnimation("open")
    inst.SoundEmitter:PlaySound("dontstarve/common/icebox_open")
end

local function onclose(inst)
    --inst.AnimState:PlayAnimation("close")
    inst.SoundEmitter:PlaySound("dontstarve/common/icebox_close")
end
local container_prefabid = "portable_dragonfall_furnace"

---------------改变容器动画----------------------

local function checkTarContainer(m, id)
    return m.container and m.container.prefab == id and m.container or nil
end

AddClassPostConstruct("widgets/containerwidget", function(self)
    local old_Open = self.Open

    function self:Open(container, doer, ...)
        if old_Open ~= nil then
            old_Open(self, container, doer, ...)
        end

        local box = checkTarContainer(self, container_prefabid)
        if box then
            if self.bganim ~= nil and self.bganim.GetAnimState ~= nil then
                -- 缩放
                self.bganim:SetScale(1, 0.75, 1)

                -- 改颜色
                -- self.bganim:GetAnimState():SetMultColour(0.5, 0.7, 0.9, 1)
                self.bganim:GetAnimState():SetHue(.45)
            end
        end
    end
end)


-----------------------------------------------
-- 便携冰炉
AddPrefabPostInit('portable_dragonfall_furnace',function (inst)

    inst.entity:AddSoundEmitter()

    inst:AddTag("fridge")

    --熔炉
    inst:AddTag("furnace")

    --HASHEATER (from heater component) added to pristine state for optimization
    inst:AddTag("HASHEATER")

    if not TheWorld.ismastersim then
        return inst
    end
    if inst.components.edible then
        inst:RemoveComponent("edible")
    end
    if inst.components.stackable then
        inst:RemoveComponent("stackable")
    end
    if inst.components.burnable then
        inst:RemoveComponent("burnable")
    end

    ----------------------------------
    if inst.components.workable == nil then
        inst:AddComponent("workable")
        inst.components.workable:SetWorkAction(ACTIONS.HAMMER)
        inst.components.workable:SetWorkLeft(6)
        inst.components.workable:SetOnFinishCallback(onworkfinished)
        inst.components.workable:SetOnWorkCallback(onworked)
    end
    if inst.components.lootdropper == nil then
        inst:AddComponent("lootdropper")
        inst.components.lootdropper:SetLoot({ "bluegem", "nitre", "dragon_scales" })
        inst.components.lootdropper:AddChanceLoot("dragon_scales", .01)
        inst.components.lootdropper:AddChanceLoot("ice", .5)
        inst.components.lootdropper:AddChanceLoot("ice", .1)
    end

    ----------------------------------
    inst:AddComponent("container")
    inst.components.container:WidgetSetup("portable_dragonfall_furnace")
    inst.components.container.onopenfn = onopen
    inst.components.container.onclosefn = onclose

    --inst:AddComponent("preserver")
    --inst.components.preserver:SetPerishRateMultiplier(0.5)

    ----------------------------------
    if inst.components.heater == nil then
        inst:AddComponent("heater")
		inst.components.heater.carriedheat = -30
        inst.components.heater.heat = -40
        inst.components.heater:SetThermics(false, true)
    end

    -- 创建灯光实体
    inst._light = SpawnPrefab("cold_furnacelight")

    -- 监听位置变化，移动 light 位置（也可跟随角色）
    local function OnOwnerChange(inst)
        local owner = inst.components.inventoryitem and inst.components.inventoryitem.owner
        if owner ~= nil then
            inst._light.entity:SetParent(owner.entity)
            inst._light:ReturnToScene()
        else
            inst._light.entity:SetParent(inst.entity)
            --inst._light:RemoveFromScene()
        end
    end

    inst._onownerchange = function() OnOwnerChange(inst) end
    inst:ListenForEvent("onputininventory", inst._onownerchange)
    inst:ListenForEvent("ondropped", inst._onownerchange)

    -- 清理灯光实体函数
    local function KillLight(inst)
        if inst._light ~= nil then
            inst._light:Remove()
            inst._light = nil
        end
    end

    -- 监听物品被移除（被吃掉、摧毁等情况）
    inst:ListenForEvent("onremove", KillLight)
    -- 控制亮度（你可以自己控制发光条件）
    --inst._light.Light:SetIntensity(0.5) -- 或者动态调节
    inst._light.Light:Enable(true)
end)


-------------------------------
