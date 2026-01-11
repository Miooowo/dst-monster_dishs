--- 写好buff表后, 调用方式为 实体方法 AddDebuff , 如果你用的是本插件生成的模版,那么名字前面还要加上 buff_ 前缀, 这一点和官方是一致的

local GHOSTVISION_NIGHTVISION_COLOURCUBES =
{
    day = "images/colour_cubes/spring_day_cc.tex",
	dusk = "images/colour_cubes/spring_day_cc.tex",
	night = "images/colour_cubes/spring_day_cc.tex",
	full_moon = "images/colour_cubes/spring_day_cc.tex",
--}
  --  nightvision_fruit = true, -- NOTES(DiogoW): Here for convinience.
}
local function DoT_OnTick(inst, target)
	if target.components.talker ~= nil and target.components.health ~= nil and not target.components.health:IsDead() and target:HasTag("idle") then
		target.components.talker:Say(GetString(target, "ANNOUNCE_FIRENETTLE_TOXIN"))
	end
end
local function OnTick(inst, target)
    if target.components.health ~= nil and
        not target.components.health:IsDead() and
        not target:HasTag("playerghost") then
        target.components.health:DoDelta(-TUNING.JELLYBEAN_TICK_VALUE, nil, "jellybean")
    else
        inst.components.debuff:Stop()
    end
end
---@type data_buff[]
local data = {
    {
        id = 'eyeballvision_buff',
        onattachedfn = function (inst, target, id)
            inst.entity:SetParent(target.entity)
            inst.Transform:SetPosition(0, 0, 0)

            inst:ListenForEvent("death", function()
                inst.components.debuff:Stop()
            end, target)

            if target.components.playervision then
                target.components.playervision:PushForcedNightVision(inst, 1, GHOSTVISION_NIGHTVISION_COLOURCUBES, true)
            end
        end,
        ondetachedfn = function (inst, target, id)
            if target ~= nil and target:IsValid() then
                if target.components.playervision ~= nil then
                    target.components.playervision:PopForcedNightVision(inst)
                    --inst._enabled:set(false)
                end
            

            --if target.components.sanity ~= nil then
--target.components.sanity.externalmodifiers:RemoveModifier(inst)
            --end
            end

        -- NOTES(DiogoW): Delayed removal to let the client run the dirty event.
        inst:DoTaskInTime(10*FRAMES, inst.Remove)
        end,
        duration = TUNING.MOD_MONSTER_DISHS.BUFF_EYEBALLVISION_DURATION,
        buff_string = STRINGS.MOD_MONSTER_DISHS.BUFFS.EYEBALLVISION_BUFF.BUFF_STRING,
        attached_string = STRINGS.MOD_MONSTER_DISHS.BUFFS.EYEBALLVISION_BUFF.ATTACHED_STRING,
        detached_string = STRINGS.MOD_MONSTER_DISHS.BUFFS.EYEBALLVISION_BUFF.DETACHED_STRING,
    },
    {
        id = 'pusheart_egg_buff',
        onattachedfn = function (inst, target, id)
            inst.entity:SetParent(target.entity)
            inst.Transform:SetPosition(0, 0, 0)

            inst:ListenForEvent("death", function()
                inst.components.debuff:Stop()
            end, target)

            target:AddTag("acidrainimmune")
        end,
        ondetachedfn = function (inst, target, id)
            if target ~= nil and target:IsValid() then
                target:RemoveTag("acidrainimmune")

                if target.components.talker ~= nil and (target.components.health == nil or not target.components.health:IsDead()) then
                    target.components.talker:Say(GetString(target, "ANNOUNCE_HEALINGSALVE_ACIDBUFF_DONE"))
                end
            end
            inst:Remove()
        end,
        duration = TUNING.MOD_MONSTER_DISHS.BUFF_PUSHEART_EGG_DURATION,
        buff_string = STRINGS.MOD_MONSTER_DISHS.BUFFS.PUSHEART_EGG_BUFF.BUFF_STRING,
        attached_string = STRINGS.MOD_MONSTER_DISHS.BUFFS.PUSHEART_EGG_BUFF.ATTACHED_STRING,
        --detached_string = STRINGS.MOD_MONSTER_DISHS.BUFFS.PUSHEART_EGG.DETACHED_STRING,
    },
    {
        id = 'spicy_lavaegg_buff',
        onattachedfn = function (inst, target, id)
            inst.entity:SetParent(target.entity)
            inst.Transform:SetPosition(0, 0, 0)

            if target.components.health ~= nil then
                target.components.health.externalfiredamagemultipliers:SetModifier(inst, 1 - TUNING.ARMORDRAGONFLY_FIRE_RESIST)
            end
            if target.components.temperature ~= nil then
                target.components.temperature.overheattemp = 30000
            end
        end,
        ondetachedfn = function (inst, target, id)
            if target ~= nil and target:IsValid() then
                if target.components.health ~= nil then
                    target.components.health.externalfiredamagemultipliers:RemoveModifier(inst)
                end
                if target.components.temperature ~= nil then
                target.components.temperature.overheattemp = TUNING.OVERHEAT_TEMP
                end
            end
            inst:Remove()
        end,
        duration = TUNING.MOD_MONSTER_DISHS.BUFF_SPICY_LAVAEGG_DURATION,
        buff_string = STRINGS.MOD_MONSTER_DISHS.BUFFS.SPICY_LAVAEGG_BUFF.BUFF_STRING,
        attached_string = STRINGS.MOD_MONSTER_DISHS.BUFFS.SPICY_LAVAEGG_BUFF.ATTACHED_STRING,
        detached_string = STRINGS.MOD_MONSTER_DISHS.BUFFS.SPICY_LAVAEGG_BUFF.DETACHED_STRING,
    },
    {
        id = 'firenettle_toxin_buff',
        onattachedfn = function (inst, target, id)
            inst.entity:SetParent(target.entity)
            inst.Transform:SetPosition(0, 0, 0)

            inst:ListenForEvent("death", function()
                inst.components.debuff:Stop()
            end, target)

            if target.components.temperature ~= nil then
                target.components.temperature:SetModifier("firenettle_toxin", TUNING.FIRE_NETTLE_TOXIN_TEMP_MODIFIER)
            end

            inst:DoPeriodicTask(10, DoT_OnTick, 5, target)
        end,
        ondetachedfn = function (inst, target, id)
            if target ~= nil and target:IsValid() and target.components.temperature ~= nil then
                target.components.temperature:RemoveModifier("firenettle_toxin")

                if target.components.talker ~= nil and target.components.health ~= nil and not target.components.health:IsDead() then
                    target.components.talker:Say(GetString(target, "ANNOUNCE_FIRENETTLE_TOXIN_DONE"))
                end
            end
            inst:Remove()
            target:AddDebuff("buff_spicy_lavaegg_buff", "buff_spicy_lavaegg_buff")
        end,
        duration = TUNING.MOD_MONSTER_DISHS.BUFF_FIRENETTLE_TOXIN_DURATION,
        buff_string = STRINGS.MOD_MONSTER_DISHS.BUFFS.FIRENETTLE_TOXIN_BUFF.BUFF_STRING,
        --attached_string = STRINGS.MOD_MONSTER_DISHS.BUFFS.FIRENETTLE_TOXIN_BUFF.ATTACHED_STRING,
        --detached_string = STRINGS.MOD_MONSTER_DISHS.BUFFS.FIRENETTLE_TOXIN_BUFF.DETACHED_STRING,
    },
    {
        id = 'lunarplantbuff',
        onattachedfn = function (inst, target, id)
            inst.entity:SetParent(target.entity)
            inst.Transform:SetPosition(0, 0, 0) --in case of loading
            
            -- 添加反伤组件
            if not target.components.damagereflect then
                target:AddComponent("damagereflect")
            end
            -- 不被虚影敌对
            if target ~= nil and target:HasTag("player") then
                target:AddTag("gestaltimmune")
            end

            -- 定义反伤函数
            local function ReflectDamageFn(inst, attacker, damage, weapon, stimuli, spdamage)
                return 0,
                {
                    planar = attacker ~= nil and attacker:HasTag("shadow_aligned")
                        and TUNING.ARMOR_LUNARPLANT_REFLECT_PLANAR_DMG_VS_SHADOW
                        or TUNING.ARMOR_LUNARPLANT_REFLECT_PLANAR_DMG,
                }
            end

            local function OnReflectDamage(inst, data)
                --data.attacker is the target we are reflecting dmg to
                if data ~= nil and data.attacker ~= nil and data.attacker:IsValid() then
                    SpawnPrefab("hitsparks_reflect_fx"):Setup(inst.components.inventoryitem.owner or inst, data.attacker)
                end
            end

            -- 设置反伤函数
            target.components.damagereflect:SetReflectDamageFn(ReflectDamageFn)

            -- 监听反伤事件（可选，比如播特效）
            inst:ListenForEvent("onreflectdamage", OnReflectDamage)

            -- 天体减伤
            if target ~= nil and target.components.combat ~= nil then
                -- 保存旧的 GetAttacked
                local _OldGetAttacked = target.components.combat.GetAttacked

                target.components.combat.GetAttacked = function(self, attacker, damage, weapon, stimuli, ...)
                    if attacker ~= nil and (
                        attacker.prefab == "alterguardian_phase1" or
                        attacker.prefab == "alterguardian_phase2" or
                        attacker.prefab == "alterguardian_phase3" or
                        attacker.prefab == "smallguard_alterguardian_projectile" or
                        attacker.prefab == "largeguard_alterguardian_projectile" or
                        attacker.prefab == "alterguardian_laser"
                    ) then
                        damage = damage * 0.65 -- 减伤 35%
                        print("攻击者是："..attacker.prefab)
                    end
                    return _OldGetAttacked(self, attacker, damage, weapon, stimuli, ...)
                end

                -- 把旧函数存起来，方便移除时恢复
                target._old_alterguardian_GetAttacked = _OldGetAttacked
            end
            
            inst:ListenForEvent("death", function()
                inst.components.debuff:Stop()
            end, target)
        end,
        ondetachedfn = function (inst, target, id)
            if target ~= nil and target:IsValid() then
                if target.components.damagereflect then
                    target:RemoveComponent("damagereflect")
                end
                if target ~= nil and target.components.combat ~= nil and target._old_alterguardian_GetAttacked ~= nil then
                    -- 恢复原函数
                    target.components.combat.GetAttacked = target._old_alterguardian_GetAttacked
                    target._old_alterguardian_GetAttacked = nil
                end
            end
            --inst.Remove()
        end,
        duration = 300,
        buff_string = "亮茄外壳",
        --attached_string = STRINGS.MOD_MONSTER_DISHS.BUFFS.FIRENETTLE_TOXIN_BUFF.ATTACHED_STRING,
        --detached_string = STRINGS.MOD_MONSTER_DISHS.BUFFS.FIRENETTLE_TOXIN_BUFF.DETACHED_STRING,
    },
    {
        id = 'healthdeductionbuff',
        onattachedfn = function (inst, target, id)
            inst.entity:SetParent(target.entity)
            inst.Transform:SetPosition(0, 0, 0) --in case of loading
            inst.task = inst:DoPeriodicTask(1, OnTick, nil, target)
            inst:ListenForEvent("death", function()
                inst.components.debuff:Stop()
            end, target)
        end,
        ondetachedfn = function (inst, target, id)
            --inst.Remove()
        end,
        duration = 50,
        buff_string = "血鹿茸诅咒",
        --attached_string = STRINGS.MOD_MONSTER_DISHS.BUFFS.FIRENETTLE_TOXIN_BUFF.ATTACHED_STRING,
        --detached_string = STRINGS.MOD_MONSTER_DISHS.BUFFS.FIRENETTLE_TOXIN_BUFF.DETACHED_STRING,
    },
    --[[
    -- 木屑面包 耐饿
    {
        id = 'webbert_bread_burnrate_buff',
        onattachedfn = function (inst, target, id)
            if target.components.hunger then
                target.components.hunger.burnratemodifiers:SetModifier(inst,TUNING.MOD_WEBBER_THE_TRAINER.ITEMS.webbert_bread.hungerrate,'webbert_bread_burnrate_buff')
            end
        end,
        ondetachedfn = function (inst, target, id)
            if target.components.hunger then
                target.components.hunger.burnratemodifiers:RemoveModifier(inst,'webbert_bread_burnrate_buff')
            end
        end,
        duration = TUNING.MOD_WEBBER_THE_TRAINER.ITEMS.webbert_bread.duration,
        buff_string = STRINGS.MOD_WEBBER_THE_TRAINER.BUFFS.webbert_bread_burnrate.buff_string,
    },
    -- 料理: 蛛丝爆浆蛋 攻速加成
    {
        id = 'webbert_dish_silkglandegg_atkspeed_buff',
        onattachedfn = function (inst, target, id)
            if target.Modifier_webber_the_trainer_atkspeedmodifier then
                target:Modifier_webber_the_trainer_atkspeedmodifier(inst,TUNING.MOD_WEBBER_THE_TRAINER.ITEMS.webbert_dish_silkglandegg.buff_atkspeedadd,id)
            end
        end,
        ondetachedfn = function (inst, target, id)
            if target.RemoveModifier_webber_the_trainer_atkspeedmodifier then
                target:RemoveModifier_webber_the_trainer_atkspeedmodifier(inst,id)
            end
        end,
        duration = TUNING.MOD_WEBBER_THE_TRAINER.ITEMS.webbert_dish_silkglandegg.buff_duration,
        buff_string = STRINGS.MOD_WEBBER_THE_TRAINER.BUFFS.webbert_dish_silkglandegg_atkspeed_buff.buff_string,
        attached_string = STRINGS.MOD_WEBBER_THE_TRAINER.BUFFS.webbert_dish_silkglandegg_atkspeed_buff.attached_string,
        detached_string = STRINGS.MOD_WEBBER_THE_TRAINER.BUFFS.webbert_dish_silkglandegg_atkspeed_buff.detached_string,
    },
    -- 料理: 月光蛛网冻 移速加成
    {
        id = 'webbert_dish_mushroomsilkjelly_buff',
        onattachedfn = function (inst, target, id)
            if target.components.locomotor then
                target.components.locomotor:SetExternalSpeedMultiplier(inst, id, TUNING.MOD_WEBBER_THE_TRAINER.ITEMS.webbert_dish_mushroomsilkjelly.buff_walkspeedmult)
            end
        end,
        ondetachedfn = function (inst, target, id)
            if target.components.locomotor then
                target.components.locomotor:RemoveExternalSpeedMultiplier(inst, id)
            end
        end,
        duration = TUNING.MOD_WEBBER_THE_TRAINER.ITEMS.webbert_dish_mushroomsilkjelly.buff_duration,
        buff_string = STRINGS.MOD_WEBBER_THE_TRAINER.BUFFS.webbert_dish_mushroomsilkjelly_buff.buff_string,
        attached_string = STRINGS.MOD_WEBBER_THE_TRAINER.BUFFS.webbert_dish_mushroomsilkjelly_buff.attached_string,
        detached_string = STRINGS.MOD_WEBBER_THE_TRAINER.BUFFS.webbert_dish_mushroomsilkjelly_buff.detached_string,
    },
    -- 料理: 活力孢子羹 san,血契
    {
        id = 'webbert_dish_sporeglandsoup_buff',
        onattachedfn = function (inst, target, id)
            sugar:taskDoPeriodicForAWhile(target, 'taskperiod_'..id,1,nil,function ()
                if target and target.components.sanity then
                    target.components.sanity:DoDelta(TUNING.MOD_WEBBER_THE_TRAINER.ITEMS.webbert_dish_sporeglandsoup.buff_regensan,true)
                end
            end)
            if target.components.webbert_soul then
                target.components.webbert_soul:SetModifier(inst,TUNING.MOD_WEBBER_THE_TRAINER.ITEMS.webbert_dish_sporeglandsoup.buff_bloodpact_modifier,id)
            end
        end,
        ondetachedfn = function (inst, target, id)
            sugar:taskCancel(target,'taskperiod_'..id)
            if target.components.webbert_soul then
                target.components.webbert_soul:RemoveModifier(inst,id)
            end
        end,
        duration = TUNING.MOD_WEBBER_THE_TRAINER.ITEMS.webbert_dish_sporeglandsoup.buff_duration,
        buff_string = STRINGS.MOD_WEBBER_THE_TRAINER.BUFFS.webbert_dish_sporeglandsoup_buff.buff_string,
        -- attached_string = STRINGS.MOD_WEBBER_THE_TRAINER.BUFFS.webbert_dish_sporeglandsoup_buff.attached_string,
        -- detached_string = STRINGS.MOD_WEBBER_THE_TRAINER.BUFFS.webbert_dish_sporeglandsoup_buff.detached_string,
    },
    
    -- 料理: 龙脊焚劫烩 霸体
    {
        id = 'webbert_dish_dragoninfernostew_buff',
        onattachedfn = function (inst, target, id)
            target:AddStamp('superarmor')
        end,
        ondetachedfn = function (inst, target, id)
            target:RemoveStamp('superarmor')
        end,
        duration = TUNING.MOD_WEBBER_THE_TRAINER.ITEMS.webbert_dish_dragoninfernostew.buff_duration,
        buff_string = STRINGS.MOD_WEBBER_THE_TRAINER.BUFFS.webbert_dish_dragoninfernostew_buff.buff_string,
    },
    -- 料理: 轮回之心 死而复生
    {
        id = 'webbert_dish_respawnheart_buff',
        onattachedfn = function (inst, target, id)
            target:AddStamp('respawn_after_death')
        end,
        ondetachedfn = function (inst, target, id)
            -- 死亡后buff会移除, 所以这里根本不跑
        end,
        duration = 99*60,
        buff_string = STRINGS.MOD_WEBBER_THE_TRAINER.BUFFS.webbert_dish_respawnheart_buff.buff_string,
        paused = true,
    },
    ]]
}


return data