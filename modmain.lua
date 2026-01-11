--[[
Author: Miooowo
Date: 2025-07-15 02:23:40
LastEditors: Miooowo
LastEditTime: 2025-07-15 02:37:29
Description: Although I rarely use github, I still registered it: https://github.com/Miooowo

Copyright (c) 2025 by Miooowo, All Rights Reserved. 
--]]
---@diagnostic disable: lowercase-global, undefined-global, trailing-space

GLOBAL.setmetatable(env,{__index=function(t,k) return GLOBAL.rawget(GLOBAL,k) end})

---@type string
local modid = 'monster_dishs' -- 定义唯一modid

---@type LAN_TOOL_COORDS
COORDS_monster_dishs = require('core_'..modid..'/utils/coords')
---@type LAN_TOOL_SUGARS
SUGAR_monster_dishs = require('core_'..modid..'/utils/sugar')

rawset(GLOBAL,'COORDS_monster_dishs',COORDS_monster_dishs)
rawset(GLOBAL,'SUGAR_monster_dishs',SUGAR_monster_dishs)


PrefabFiles = {
	'monster_dishs_module_buffs',
	'monster_dishs_module_dishes',
	-- 'monster_dishs_module_particle',
	'furnacelight',

}

---@type asset[]
Assets = {

}
-- 导入mod配置
for _,v in ipairs({
	'_lang',
	'_epicdish_masterfood',

}) do TUNING[string.upper('CONFIG_'..modid..v)] = GetModConfigData(modid..v) end


-- 导入常量表
modimport('scripts/core_'..modid..'/data/tuning.lua')

-- 导入工具
modimport('scripts/core_'..modid..'/utils/_register.lua')

-- 导入功能API
modimport('scripts/core_'..modid..'/api/_register.lua')

-- 导入语言文件
modimport('scripts/core_'..modid..'/languages/'..TUNING[string.upper('CONFIG_'..modid..'_LANG')]..'.lua')


-- 导入人物
-- modimport('scripts/data_avatar/data_avatar_xxx.lua')

-- 导入调用器
-- modimport('scripts/core_'..modid..'/callers/caller_attackperiod.lua')
-- modimport('scripts/core_'..modid..'/callers/caller_badge.lua')
modimport('scripts/core_'..modid..'/callers/caller_ca.lua')
--('scripts/core_'..modid..'/callers/caller_changeactionsg.lua')
modimport('scripts/core_'..modid..'/callers/caller_container.lua')
modimport('scripts/core_'..modid..'/callers/caller_dish.lua')
-- modimport('scripts/core_'..modid..'/callers/caller_keyhandler.lua')
-- modimport('scripts/core_'..modid..'/callers/caller_onlyusedby.lua')
-- modimport('scripts/core_'..modid..'/callers/caller_recipes.lua')
-- modimport('scripts/core_'..modid..'/callers/caller_stack.lua')


-- 导入零散功能模块 (自用 可以无视) (如果你要启用某个模块, 先看该manager文件里面的置顶注释)
-- modimport('scripts/core_monster_dishs/managers/atk_speed_from_alt.lua') -- 功能(无需修改): alt写的修改攻速模块 修正版
-- modimport('scripts/core_monster_dishs/managers/bugfix_aoetargeting.lua') -- 当你使用官方组件来写技能时,貌似会因为没有正确移除 reticule 组件,导致玩家的轮盘施法放不出来,本文件就是用来修复这个bug的
-- modimport('scripts/core_monster_dishs/managers/bugfix_souljump.lua') -- 当你使用官方组件来写武器技能时, 会导致和 小恶魔的灵魂跳跃 冲突, 具体我忘了, 总之这个文件就是用来修复这个bug的
-- modimport('scripts/core_monster_dishs/managers/build_data_transfer.lua') -- 功能(需要填写): 制作物品过程涉及数据传输 (只能传输1件原材料的数据)
-- modimport('scripts/core_monster_dishs/managers/cantequip_whennodurability.lua') -- 功能(无需修改): 本文件用来管理,装备耐久用尽时的逻辑
-- modimport('scripts/core_monster_dishs/managers/cd_in_itemtile.lua') -- 功能(无需修改): 在物品栏以数字形式显示的cd
-- modimport('scripts/core_monster_dishs/managers/dmg_sys.lua') -- 管理: 用这个文件管理伤害处理吧
-- modimport('scripts/core_monster_dishs/managers/event_hook.lua') -- 功能(需要填写): 勾 event
-- modimport('scripts/core_monster_dishs/managers/invincible.lua') -- 功能(无需修改): 设置无敌的

------------------------------------
modimport('scripts/core_monster_dishs/managers/is_mod_enabled.lua') -- 功能(无需修改): 判断某个mod有没有开启 的前置
if SUGAR_monster_dishs:checkMODEnabledByModInfoName("Cycas的生活质量更新") 
		or SUGAR_monster_dishs:checkMODEnabledByModInfoName("Cycas's QOL Update") then
	TUNING.CYCASQOL_UPDATE = true
else
	TUNING.CYCASQOL_UPDATE = false
end

if not TUNING.CYCASQOL_UPDATE then
	AddSimPostInit(function()
		if TheWorld then
			-- 如果之前没注册，则初始化表
			TheWorld.wood_to_charcoal_map = TheWorld.wood_to_charcoal_map or {
				log = 1,
				livinglog = 3,
				driftwood_log = 2,
				--logchunk = 3,
			-- giantlog = 5,
			}

			-- 注册一个可供其他模组使用的接口
			function TheWorld:AddWoodCharcoalMapping(prefabname, count)
				if type(prefabname) == "string" and type(count) == "number" then
					self.wood_to_charcoal_map[prefabname] = count
				end
			end
		end
	end)
end

if SUGAR_monster_dishs:checkMODEnabledByModInfoName("蜘蛛子") 
		or SUGAR_monster_dishs:checkMODEnabledByModInfoName("kumoko") then
	TUNING.KUMOKO_YES = true
else
	TUNING.KUMOKO_YES = false
end
--------------------------------
-- modimport('scripts/core_monster_dishs/managers/last_atk_weapon.lua') -- 功能(无需修改): 获取攻击者上次使用的武器
modimport('scripts/core_monster_dishs/managers/misc.lua') -- 杂项
-- modimport('scripts/core_monster_dishs/managers/participate_kill.lua') -- 功能(无需修改): 联合击杀(参与击杀), 判断生物死亡时, 某个玩家有没有贡献伤害(参与战斗)
-- modimport('scripts/core_monster_dishs/managers/quick_announce.lua') -- 功能(需要填写): alt + 左键点击库存物品宣告
-- modimport('scripts/core_monster_dishs/managers/sort_recipes.lua') -- 功能(需要填写): 给配方排序
modimport('scripts/core_monster_dishs/managers/trade.lua') -- 功能(无需修改,但需要填写其他地方): 添加通用的交易升级功能


-- 导入UI

-- 注册客机组件

-- 导入钩子 It's my勾
---@type string[]
local files_hook = {
	'add_bossloot', -- 增加巨兽掉落物
	'add_componentaction', -- 添加或修改动作
	"pot_fillers", -- 增加烹饪锅填充物
	'fix_epicloot_tag', -- 巨兽掉落物标签
	'fix_dish',
	'fix_logtag', -- 增加木头标签
}
for _,v in ipairs(files_hook) do
	modimport('scripts/core_'..modid..'/hooks/'..v..'.lua')
end