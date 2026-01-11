--[[
Author: Miooowo
Date: 2025-07-15 02:23:40
LastEditors: Miooowo
LastEditTime: 2025-07-19 16:46:15
Description: Although I rarely use github, I still registered it: https://github.com/Miooowo

Copyright (c) 2025 by Miooowo, All Rights Reserved. 
--]]
---@diagnostic disable: lowercase-global, undefined-global, trailing-space
-- 本地化
local op={{'A',97},{'B',98},{'C',99},{'D',100},{'E',101},{'F',102},{'G',103},{'H',104},{'I',105},{'J',106},{'K',107},{'L',108},{'M',109},{'N',110},{'O',111},{'P',112},{'Q',113},{'R',114},{'S',115},{'T',116},{'U',117},{'V',118},{'W',119},{'X',120},{'Y',121},{'Z',122},{'0',48},{'1',49},{'2',50},{'3',51},{'4',52},{'5',53},{'6',54},{'7',55},{'8',56},{'9',57}}
local modid = 'monster_dishs'
local LANGS = {
    ['zh'] = {
        name = '怪物料理：联机版',
        description = [[
添加了更多以怪物掉落物为素材的料理。
使用怪物肉可以烹饪怪物肉相关料理。

新增料理：辉煌茄壳煲，带刺黑麦面包
也许我们应该懂得学会“拒绝”他人。
]],
        config = {
            -- {'设置的id','设置的名称','聚焦时显示的提示',默认值,{
            --     {选项一,值},
            --     {选项二,值}
            -- }},
            {'语言'},
            {modid..'_lang','语言','语言','cn',{
                {'简体中文','cn'},
                {'English','en'},
                {'한국어','ko'},
                {'Русский','ru'},
            }},
            {'功能'},
            -- {modid..'_dmgmult','伤害倍率','调整伤害倍率',1,{
            --     {'0.5倍',0.5},
            --     {'1倍',1},
            --     {'2倍',2}
            -- }}
            {modid..'_epicdish_masterfood','巨兽料理为大厨料理','',true,{
                {'对的',true,'普通烹饪锅不可出Boss料理'},
                {'不对',false,'普通烹饪锅可出Boss料理'},
            }},
        }
    },
    ['en'] = {
        name = 'Monster cuisine:DST',
        description = [[
Added more dishes that use monster drops as ingredients. 
Use monster meat to cook monster meat related dishes.
몬스터 드롭을 재료로 사용하는 요리가 추가되었습니다. 
몬스터 고기를 사용해 몬스터 고기 관련 요리를 요리하세요.
]],
        config = {
            {'LANGUAGE|언어'},
            {modid..'_lang','language','choose language\n언어를 선택하세요','en',{
                {'简体中文','cn','Simplified Chinese\n간체 중국어'},
                {'English','en','영어'},
                {'한국어','ko','Korean'},
                {'Русский','ru','Russian'},
            }},
            {'FUNCTIONS|기능'},
            -- {modid..'_dmgmult','Damage Mult','Damage Mult Settings',{
            --     {'x0.5',0.5},
            --     {'x1',1},
            --     {'x2',2}
            -- }}
            {modid..'_epicdish_masterfood','Epic dish is master food','',true,{
                {'yes',true,'The Crock Pot cant produce Boss dishes\n크록팟은 보스 요리를 만들 수 없습니다.'},
                {'no',false,'The Crock Pot can produce Boss dishes\n크록팟은 보스 요리를 만들 수 있습니다'},
            }},
        }
    }
}

-- 决定当前用的语言
local cur = (locale == 'zh' or locale == 'zhr') and 'zh' or 'en'

-- mod相关信息
version = '1.4.0'
author = 'ClockCycas'
forumthread = ''
api_version = 10
priority = 0 -- 加载优先级，越低加载越晚，默认为0

dst_compatible = true -- 联机版适配性
dont_starve_compatible = false -- 单机版适配性
reign_of_giants_compatible = false -- 单机版：巨人国适配性
all_clients_require_mod = true -- 服务端/所有端模组
-- server_only_mod = true -- 仅服务端模组
-- client_only_mod = true -- 仅客户端模组
server_filter_tags = {} -- 创意工坊模组分类标签
icon_atlas = 'modicon.xml' -- 图集
icon = 'modicon.tex' -- 图标

-- 以下自动配置
name = LANGS[cur].name
description = LANGS[cur].description

local config = LANGS[cur].config or {}
local _configuration_options = {}
for i = 1, #config do
    local options = {}
    if config[i][5] then
        for k = 1, #config[i][5] do
            options[k] = {description = config[i][5][k][1], data = config[i][5][k][2], hover = config[i][5][k][3]}
        end
    end
    _configuration_options[i] = {
        name = config[i][1],
        label = config[i][2],
        hover = config[i][3] or '',
        default = config[i][4] or false,
        options = #options>0 and options or {{description = "", data = false, hover = ""}},
    }
end

configuration_options = _configuration_options