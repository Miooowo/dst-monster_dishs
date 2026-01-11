---@diagnostic disable: lowercase-global, undefined-global, trailing-space

local modid = 'monster_dishs'

local data = _require('core_'..modid..'/data/changeactionsg')

API.CHANGEACTIONSG:main(data)