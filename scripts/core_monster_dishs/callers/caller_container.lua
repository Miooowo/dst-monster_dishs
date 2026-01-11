---@diagnostic disable: lowercase-global, undefined-global, trailing-space

local modid = 'monster_dishs'

local data = _require('core_'..modid..'/data/containers')

API.CONTAINER:main(data)