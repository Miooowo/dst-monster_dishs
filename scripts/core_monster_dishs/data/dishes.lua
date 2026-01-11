---@diagnostic disable: lowercase-global, undefined-global, trailing-space

---@type data_dish
local dishes = {} -- 键为料理名的料理定义表
-- 我只是一个例子,请把我注释掉
--[[
dishes.lan_m_chips = {
    test = function(cooker, names, tags) -- 料理的测试函数，条件进行数值比较前必须判空
        return ((names.potato or 0) + (names.potato_cooked or 0)) == 3 and (names.butter or 0) == 1
    end,
    weight = 10, -- 食谱权重
    priority = 99, -- @Runar: 料理优先级，严格的测试函数配合设定合理的料理优先级才能铸就好的料理。无端99还条件简单的无疑是给自己和其他模组添麻烦
    foodtype = FOODTYPE.VEGGIE, -- 食物类型
    perishtime = 7, --腐烂时间/天
    hunger = 20,
    sanity = 1,
    health = 1,
    cooktime = 5, -- 烹饪时间/s
    floater = {'med', nil, 0.55}, -- 设置料理漂浮水面的数据
    potlevel = "low", -- 动画在烹饪锅的位置高低,建议一个mod中所有料理固定一个值
    -- prefabs = {}, -- 该料理被注册为预制物之前需要先加载的预制物
    -- tags = { "honeyed" }, -- 将被添加到预制物的tags
    -- oneat_desc = "juice!", -- 烹饪指南中会显示的描述语
    oneatenfn = function(inst, eater) -- 食用后执行的函数，在此实现buff
        -- eater:AddDebuff("buff_electricattack", "buff_electricattack")
    end,
    -- card_def = {ingredient = {{ "potato", 3 }, { "butter", 1 }}}, -- 将生成对应的食谱卡
    -- imagename = "lan_m_chips", -- 贴图,不写则用prefab名
    -- atlasname = "images/inventoryimages/lan_m_chips.xml", -- 图集,不写则用inventoryimages
    -- cookbook_tex = "lan_m_chips_cookbook", -- 烹饪指南中显示的图片名,不写则用prefab名
    -- cookbook_atlas = "images/inventoryimages/lan_m_chips_cookbook.xml", -- 烹饪指南中显示的图片图集,不写则用inventoryimages

    lan = {
        -- noedible = true,
        -- nostackable = true,
        -- nospiced = true,
    },
    

    -- isMasterfood = true, -- 是否大厨料理
    -- maxstacksize = 40, -- 最大堆叠数量 不清楚的童鞋不要填这一项
    -- onperishreplacement = nil, -- 腐烂产物，默认为腐烂物
    -- perishfn = nil, -- 腐烂时的回调函数

}
]]
-- -----------------------------------------------------------------------------
--                                    怪物肉系列                                     
-- -----------------------------------------------------------------------------

-- ---------------------------------- 怪物肉丸 -------------------------------------
dishes.monster_meatballs = {
    test = function(cooker, names, tags) -- 料理的测试函数，条件进行数值比较前必须判空
        return tags.monster == 1 and not tags.inedible
    end,
    weight = 5, -- 食谱权重
    priority = -1, -- @Runar: 料理优先级，严格的测试函数配合设定合理的料理优先级才能铸就好的料理。无端99还条件简单的无疑是给自己和其他模组添麻烦
    foodtype = FOODTYPE.MEAT, -- 食物类型
    secondaryfoodtype = FOODTYPE.MONSTER,
    perishtime = 10, --腐烂时间/天
    hunger = 25,
    sanity = -10,
    health = -10,
    cooktime = .5, -- 烹饪时间/s
    floater = {'med', nil, 0.55}, -- 设置料理漂浮水面的数据
    potlevel = "high", -- 动画在烹饪锅的位置高低,建议一个mod中所有料理固定一个值
    -- prefabs = {}, -- 该料理被注册为预制物之前需要先加载的预制物
    tags = { "monstermeat" }, -- 将被添加到预制物的tags
    oneat_desc = STRINGS.UI.COOKBOOK.FOOD_EFFECTS_NONE, -- 烹饪指南中会显示的描述语
    oneatenfn = function(inst, eater) -- 食用后执行的函数，在此实现buff
        -- eater:AddDebuff("buff_electricattack", "buff_electricattack")
    end,
    -- card_def = {ingredient = {{ "potato", 3 }, { "butter", 1 }}}, -- 将生成对应的食谱卡
    imagename = "monster_meatballs", -- 贴图,不写则用prefab名
    atlasname = "images/inventoryimages/monster_meatballs.xml", -- 图集,不写则用inventoryimages
    --cookbook_tex = "monster_meatballs", -- 烹饪指南中显示的图片名,不写则用prefab名
    --cookbook_atlas = "images/cookbooks/monster_meatballs.xml", -- 烹饪指南中显示的图片图集,不写则用inventoryimages

    lan = {
        -- noedible = true,
        -- nostackable = true,
        -- nospiced = true,
        functional_medal_cook_certificate_consume = 5,
        functional_medal_justice_certificate_consume = 6
    },
    
    -- isMasterfood = true, -- 是否大厨料理
    -- maxstacksize = 40, -- 最大堆叠数量 不清楚的童鞋不要填这一项
    -- onperishreplacement = nil, -- 腐烂产物，默认为腐烂物
    -- perishfn = nil, -- 腐烂时的回调函数

}
-- ---------------------------------- 怪物肉汤 -------------------------------------
dishes.monster_meaty_stew = {
    test = function(cooker, names, tags) -- 料理的测试函数，条件进行数值比较前必须判空
        return tags.monster and tags.monster >= 3 and not tags.inedible
    end,
    weight = 1, -- 食谱权重
    priority = 11, -- @Runar: 料理优先级，严格的测试函数配合设定合理的料理优先级才能铸就好的料理。无端99还条件简单的无疑是给自己和其他模组添麻烦
    foodtype = FOODTYPE.MEAT, -- 食物类型
    secondaryfoodtype = FOODTYPE.MONSTER,
    perishtime = 10, --腐烂时间/天
    hunger = 85,
    sanity = -35,
    health = -20,
    temperature = TUNING.HOT_FOOD_BONUS_TEMP,
    temperatureduration = TUNING.FOOD_TEMP_LONG,
    cooktime = .5, -- 烹饪时间/s
    floater = {'small', nil, nil}, -- 设置料理漂浮水面的数据
    potlevel = "high", -- 动画在烹饪锅的位置高低,建议一个mod中所有料理固定一个值
    -- prefabs = {}, -- 该料理被注册为预制物之前需要先加载的预制物
    tags = { "monstermeat" }, -- 将被添加到预制物的tags
    oneat_desc = STRINGS.UI.COOKBOOK.FOOD_EFFECTS_HOT_FOOD, -- 烹饪指南中会显示的描述语
    oneatenfn = function(inst, eater) -- 食用后执行的函数，在此实现buff
        -- eater:AddDebuff("buff_electricattack", "buff_electricattack")
    end,
    -- card_def = {ingredient = {{ "potato", 3 }, { "butter", 1 }}}, -- 将生成对应的食谱卡
    imagename = "monster_meaty_stew", -- 贴图,不写则用prefab名
    atlasname = "images/inventoryimages/monster_meaty_stew.xml", -- 图集,不写则用inventoryimages
    --cookbook_tex = "monster_meatballs", -- 烹饪指南中显示的图片名,不写则用prefab名
    --cookbook_atlas = "images/cookbooks/monster_meatballs.xml", -- 烹饪指南中显示的图片图集,不写则用inventoryimages

    lan = {
        -- noedible = true,
        -- nostackable = true,
        -- nospiced = true,
        functional_medal_cook_certificate_consume = 5,
        functional_medal_justice_certificate_consume = 8
    },
    
    -- isMasterfood = true, -- 是否大厨料理
    -- maxstacksize = 40, -- 最大堆叠数量 不清楚的童鞋不要填这一项
    -- onperishreplacement = nil, -- 腐烂产物，默认为腐烂物
    -- perishfn = nil, -- 腐烂时的回调函数

}
-- ---------------------------------- 地狱水饺 -------------------------------------
dishes.devil_pierogi = {
    test = function(cooker, names, tags) -- 料理的测试函数，条件进行数值比较前必须判空
        return tags.egg and tags.monster == 1 and tags.veggie and tags.veggie >= 0.5 and not tags.inedible 
    end,
    weight = 5, -- 食谱权重
    priority = 5, -- @Runar: 料理优先级，严格的测试函数配合设定合理的料理优先级才能铸就好的料理。无端99还条件简单的无疑是给自己和其他模组添麻烦
    foodtype = FOODTYPE.MEAT, -- 食物类型
    secondaryfoodtype = FOODTYPE.MONSTER,
    perishtime = 20, --腐烂时间/天
    hunger = TUNING.CALORIES_MEDSMALL, --18.75
    sanity = -10,
    health = 20,
    cooktime = 0.75, -- 烹饪时间/s 
    floater = {"med", nil, 0.65}, -- 设置料理漂浮水面的数据
    potlevel = "high", -- 动画在烹饪锅的位置高低,建议一个mod中所有料理固定一个值
    -- prefabs = {}, -- 该料理被注册为预制物之前需要先加载的预制物
    tags = { "monstermeat" }, -- 将被添加到预制物的tags
    oneat_desc = STRINGS.UI.COOKBOOK.FOOD_EFFECTS_NONE, -- 烹饪指南中会显示的描述语
    oneatenfn = function(inst, eater) -- 食用后执行的函数，在此实现buff
        -- eater:AddDebuff("buff_electricattack", "buff_electricattack")
    end,
    -- card_def = {ingredient = {{ "potato", 3 }, { "butter", 1 }}}, -- 将生成对应的食谱卡
    imagename = "devil_pierogi", -- 贴图,不写则用prefab名
    atlasname = "images/inventoryimages/devil_pierogi.xml", -- 图集,不写则用inventoryimages
    --cookbook_tex = "monster_meatballs", -- 烹饪指南中显示的图片名,不写则用prefab名
    --cookbook_atlas = "images/cookbooks/monster_meatballs.xml", -- 烹饪指南中显示的图片图集,不写则用inventoryimages

    lan = {
        -- noedible = true,
        -- nostackable = true,
        -- nospiced = true,
        functional_medal_cook_certificate_consume = 5,
        functional_medal_justice_certificate_consume = 6
    },
    
    -- isMasterfood = true, -- 是否大厨料理
    -- maxstacksize = 40, -- 最大堆叠数量 不清楚的童鞋不要填这一项
    -- onperishreplacement = nil, -- 腐烂产物，默认为腐烂物
    -- perishfn = nil, -- 腐烂时的回调函数

}
-- ---------------------------------- 怪物肉串 -------------------------------------
dishes.monster_kabobs = {
    test = function(cooker, names, tags) -- 料理的测试函数，条件进行数值比较前必须判空
        return names.twigs and tags.monster and tags.monster >= 1 and (tags.inedible and tags.inedible <= 1)
    end,
    weight = 5, -- 食谱权重
    priority = 5, -- @Runar: 料理优先级，严格的测试函数配合设定合理的料理优先级才能铸就好的料理。无端99还条件简单的无疑是给自己和其他模组添麻烦
    foodtype = FOODTYPE.MEAT,
    secondaryfoodtype = FOODTYPE.MONSTER,
    health = -3,
    hunger = 37.5,
    perishtime = 15, --15天
    sanity = -6,
    temperature = TUNING.HOT_FOOD_BONUS_TEMP,
    temperatureduration = TUNING.FOOD_TEMP_LONG,
    cooktime = 1.75, -- 烹饪时间/s 1.75*20= 
    floater = {"med", nil, 0.55}, -- 设置料理漂浮水面的数据
    potlevel = "high", -- 动画在烹饪锅的位置高低,建议一个mod中所有料理固定一个值
    -- prefabs = {}, -- 该料理被注册为预制物之前需要先加载的预制物
    tags = { "monstermeat" }, -- 将被添加到预制物的tags
    oneat_desc = STRINGS.UI.COOKBOOK.FOOD_EFFECTS_HOT_FOOD, -- 烹饪指南中会显示的描述语
    oneatenfn = function(inst, eater) -- 食用后执行的函数，在此实现buff
        -- eater:AddDebuff("buff_electricattack", "buff_electricattack")
    end,
    -- card_def = {ingredient = {{ "potato", 3 }, { "butter", 1 }}}, -- 将生成对应的食谱卡
    imagename = "monster_kabobs", -- 贴图,不写则用prefab名
    atlasname = "images/inventoryimages/monster_kabobs.xml", -- 图集,不写则用inventoryimages
    --cookbook_tex = "monster_meatballs", -- 烹饪指南中显示的图片名,不写则用prefab名
    --cookbook_atlas = "images/cookbooks/monster_meatballs.xml", -- 烹饪指南中显示的图片图集,不写则用inventoryimages

    lan = {
        -- noedible = true,
        -- nostackable = true,
        -- nospiced = true,
        functional_medal_cook_certificate_consume = 5,
        functional_medal_justice_certificate_consume = 4
    },
    
    -- isMasterfood = true, -- 是否大厨料理
    -- maxstacksize = 40, -- 最大堆叠数量 不清楚的童鞋不要填这一项
    -- onperishreplacement = nil, -- 腐烂产物，默认为腐烂物
    -- perishfn = nil, -- 腐烂时的回调函数

}
-- ---------------------------------- 辣椒炖怪 -------------------------------------
dishes.monster_chili = {
    weight = 5, -- 食谱权重
    test = function(cooker, names, tags) return tags.monster and tags.veggie and tags.meat >= 1.5 and tags.veggie >= 1.5 end,
    priority = 10,
    foodtype = FOODTYPE.MEAT,
    secondaryfoodtype = FOODTYPE.MONSTER,
    health = -20,
    hunger = 37.5,
    perishtime = 10,
    sanity = -3.75,
    temperature = TUNING.HOT_FOOD_BONUS_TEMP,
    temperatureduration = TUNING.FOOD_TEMP_LONG,
    cooktime = .5,
    potlevel = "high",
    floater = {"small", nil, nil},
    card_def = {ingredients = {{"monstermeat", 2}, {"tomato", 1}, {"pepper", 1}} },
    -- prefabs = {}, -- 该料理被注册为预制物之前需要先加载的预制物
    tags = { "monstermeat" }, -- 将被添加到预制物的tags
    oneat_desc = STRINGS.UI.COOKBOOK.FOOD_EFFECTS_HOT_FOOD, -- 烹饪指南中会显示的描述语
    oneatenfn = function(inst, eater) -- 食用后执行的函数，在此实现buff
        -- eater:AddDebuff("buff_electricattack", "buff_electricattack")
    end,
    -- card_def = {ingredient = {{ "potato", 3 }, { "butter", 1 }}}, -- 将生成对应的食谱卡
    imagename = "monster_chili", -- 贴图,不写则用prefab名
    atlasname = "images/inventoryimages/monster_chili.xml", -- 图集,不写则用inventoryimages
    --cookbook_tex = "monster_meatballs", -- 烹饪指南中显示的图片名,不写则用prefab名
    --cookbook_atlas = "images/cookbooks/monster_meatballs.xml", -- 烹饪指南中显示的图片图集,不写则用inventoryimages

    lan = {
        -- noedible = true,
        -- nostackable = true,
        -- nospiced = true,
        functional_medal_cook_certificate_consume = 5,
        functional_medal_justice_certificate_consume = 6
    },
    
    -- isMasterfood = true, -- 是否大厨料理
    -- maxstacksize = 40, -- 最大堆叠数量 不清楚的童鞋不要填这一项
    -- onperishreplacement = nil, -- 腐烂产物，默认为腐烂物
    -- perishfn = nil, -- 腐烂时的回调函数

}
-- ---------------------------------- 黑蜜肉块 -------------------------------------
dishes.blackhoney_nuggets = {
    weight = 1, -- 食谱权重
    test = function(cooker, names, tags)  return names.honey and tags.monster and tags.meat <= 1.5 and not tags.inedible end,
    priority = 2,
    foodtype = FOODTYPE.MEAT,
    secondaryfoodtype = FOODTYPE.MONSTER,
    health = 10,
    hunger = 37.5,
    perishtime = 15,
    sanity = -5,
    cooktime = 1.75,
    potlevel = "high",
    tags = {"honeyed","monstermeat"},
    floater = {"med", nil, 0.7},
    card_def = {ingredients = {{"honey", 2}, {"smallmeat", 1}, {"monstermeat", 1}} },
    -- prefabs = {}, -- 该料理被注册为预制物之前需要先加载的预制物
    oneat_desc = STRINGS.UI.COOKBOOK.FOOD_EFFECTS_NONE, -- 烹饪指南中会显示的描述语
    oneatenfn = function(inst, eater) -- 食用后执行的函数，在此实现buff
        -- eater:AddDebuff("buff_electricattack", "buff_electricattack")
    end,
    -- card_def = {ingredient = {{ "potato", 3 }, { "butter", 1 }}}, -- 将生成对应的食谱卡
    imagename = "blackhoney_nuggets", -- 贴图,不写则用prefab名
    atlasname = "images/inventoryimages/blackhoney_nuggets.xml", -- 图集,不写则用inventoryimages
    --cookbook_tex = "monster_meatballs", -- 烹饪指南中显示的图片名,不写则用prefab名
    --cookbook_atlas = "images/cookbooks/monster_meatballs.xml", -- 烹饪指南中显示的图片图集,不写则用inventoryimages

    lan = {
        -- noedible = true,
        -- nostackable = true,
        -- nospiced = true,
        functional_medal_cook_certificate_consume = 5,
        functional_medal_justice_certificate_consume = 5
    },
    
    -- isMasterfood = true, -- 是否大厨料理
    -- maxstacksize = 40, -- 最大堆叠数量 不清楚的童鞋不要填这一项
    -- onperishreplacement = nil, -- 腐烂产物，默认为腐烂物
    -- perishfn = nil, -- 腐烂时的回调函数

}
-- ---------------------------------- 蜜汁卤怪 -------------------------------------
dishes.honey_monster_ham = {
    weight = 1, -- 食谱权重
    test = function(cooker, names, tags)  return names.honey and tags.monster and tags.meat > 1.5 and not tags.inedible end,
    priority = 11,
    foodtype = FOODTYPE.MEAT,
    secondaryfoodtype = FOODTYPE.MONSTER,
    health = 15,
    hunger = 75,
    perishtime = 15,
    sanity = -5,
    temperature = TUNING.HOT_FOOD_BONUS_TEMP,
    temperatureduration = TUNING.FOOD_TEMP_AVERAGE,
    cooktime = 1.75,
    tags = {"honeyed","monstermeat"},
    floater = {"small", nil, nil},
    card_def = {ingredients = {{"honey", 2}, {"monstermeat", 2}} },
    potlevel = "high",
    -- prefabs = {}, -- 该料理被注册为预制物之前需要先加载的预制物
    oneat_desc = STRINGS.UI.COOKBOOK.FOOD_EFFECTS_NONE, -- 烹饪指南中会显示的描述语
    oneatenfn = function(inst, eater) -- 食用后执行的函数，在此实现buff
        -- eater:AddDebuff("buff_electricattack", "buff_electricattack")
    end,
    -- card_def = {ingredient = {{ "potato", 3 }, { "butter", 1 }}}, -- 将生成对应的食谱卡
    imagename = "honey_monster_ham", -- 贴图,不写则用prefab名
    atlasname = "images/inventoryimages/honey_monster_ham.xml", -- 图集,不写则用inventoryimages
    --cookbook_tex = "monster_meatballs", -- 烹饪指南中显示的图片名,不写则用prefab名
    --cookbook_atlas = "images/cookbooks/monster_meatballs.xml", -- 烹饪指南中显示的图片图集,不写则用inventoryimages

    lan = {
        -- noedible = true,
        -- nostackable = true,
        -- nospiced = true,
        functional_medal_cook_certificate_consume = 5,
        functional_medal_justice_certificate_consume = 6
    },
    
    -- isMasterfood = true, -- 是否大厨料理
    -- maxstacksize = 40, -- 最大堆叠数量 不清楚的童鞋不要填这一项
    -- onperishreplacement = nil, -- 腐烂产物，默认为腐烂物
    -- perishfn = nil, -- 腐烂时的回调函数

}
-- ---------------------------------- 鲱鱼罐头 -------------------------------------
dishes.surstromming = {
    weight = 1, -- 食谱权重
    test = function(cooker, names, tags)  
        return (tags.fish and tags.fish >= 2) and (tags.monster and tags.monster >= 1) and not tags.inedible 
    end,
    priority = 31, --比海鲜牛排高1
    foodtype = FOODTYPE.MEAT,
    secondaryfoodtype = FOODTYPE.MONSTER,
    health = -20,
    hunger = 200,
    perishtime = 375,
    sanity = -75,
    temperature = TUNING.HOT_FOOD_BONUS_TEMP,
    temperatureduration = TUNING.FOOD_TEMP_AVERAGE,
    cooktime = 0.5,
    tags = {"monstermeat"},
    floater = {"small", nil, nil},
    potlevel = "med",
    -- prefabs = {}, -- 该料理被注册为预制物之前需要先加载的预制物
    oneat_desc = STRINGS.UI.COOKBOOK.FOOD_EFFECTS_NONE, -- 烹饪指南中会显示的描述语
    oneatenfn = function(inst, eater) -- 食用后执行的函数，在此实现buff
        -- eater:AddDebuff("buff_electricattack", "buff_electricattack")
    end,
    -- card_def = {ingredient = {{ "potato", 3 }, { "butter", 1 }}}, -- 将生成对应的食谱卡
    imagename = "surstromming", -- 贴图,不写则用prefab名
    atlasname = "images/inventoryimages/surstromming.xml", -- 图集,不写则用inventoryimages
    --cookbook_tex = "monster_meatballs", -- 烹饪指南中显示的图片名,不写则用prefab名
    --cookbook_atlas = "images/cookbooks/monster_meatballs.xml", -- 烹饪指南中显示的图片图集,不写则用inventoryimages

    lan = {
        -- noedible = true,
        -- nostackable = true,
        -- nospiced = true,
        functional_medal_cook_certificate_consume = 5,
        functional_medal_justice_certificate_consume = 10
    },
    
    -- isMasterfood = true, -- 是否大厨料理
    -- maxstacksize = 40, -- 最大堆叠数量 不清楚的童鞋不要填这一项
    -- onperishreplacement = nil, -- 腐烂产物，默认为腐烂物
    -- perishfn = nil, -- 腐烂时的回调函数

}
-- -----------------------------------------------------------------------------
--                                    恶味料理                                      
-- -----------------------------------------------------------------------------

-- ----------------------------------- 脓心蛋 -------------------------------------
dishes.pusheart_egg = {
    weight = 1, -- 食谱权重
    test = function(cooker, names, tags)  
        return names.slurtleslime and names.glommerfuel and tags.egg and tags.egg >= 1 and not tags.inedible 
    end,
    priority = 5,
    foodtype = FOODTYPE.GOODIES,
    health = 60,
    hunger = 28.125,
    perishtime = 40,
    sanity = -65,
    --temperature = TUNING.HOT_FOOD_BONUS_TEMP,
    --temperatureduration = TUNING.FOOD_TEMP_AVERAGE,
    cooktime = 0.45,
    tags = {"pus"},
    floater = {"small", 0.1, 0.8},
    potlevel = "low",
    prefabs = {"buff_pusheart_egg_buff"}, -- 该料理被注册为预制物之前需要先加载的预制物
    oneat_desc = STRINGS.MOD_MONSTER_DISHS.COOKBOOK_DESC.PUSHEART_EGG, -- 烹饪指南中会显示的描述语
    oneatenfn = function(inst, eater) -- 食用后执行的函数，在此实现buff
        -- eater:AddDebuff("buff_electricattack", "buff_electricattack")
        eater:AddDebuff("buff_pusheart_egg_buff", "buff_pusheart_egg_buff")
        eater:RemoveDebuff("healingsalve_acidbuff", "healingsalve_acidbuff")
    end,
    card_def = {ingredient = {{ "slurtleslime", 1 }, { "glommerfuel", 1 }, { "bird_egg", 2 }}}, -- 将生成对应的食谱卡
    imagename = "pusheart_egg", -- 贴图,不写则用prefab名
    atlasname = "images/inventoryimages/pusheart_egg.xml", -- 图集,不写则用inventoryimages
    --cookbook_tex = "monster_meatballs", -- 烹饪指南中显示的图片名,不写则用prefab名
    --cookbook_atlas = "images/cookbooks/monster_meatballs.xml", -- 烹饪指南中显示的图片图集,不写则用inventoryimages

    lan = {
        -- noedible = true,
        -- nostackable = true,
        -- nospiced = true,
        functional_medal_cook_certificate_consume = 5
    },
    
    -- isMasterfood = true, -- 是否大厨料理
    -- maxstacksize = 40, -- 最大堆叠数量 不清楚的童鞋不要填这一项
    -- onperishreplacement = nil, -- 腐烂产物，默认为腐烂物
    -- perishfn = nil, -- 腐烂时的回调函数

}
-- -----------------------------------------------------------------------------
--                                    素食系列                                      
-- -----------------------------------------------------------------------------

-- ---------------------------------- 辉煌茄壳煲 ------------------------------------
--
dishes.brilliance_brigtshusk_ball = {
    weight = 5, -- 食谱权重
    test = function(cooker, names, tags)  
        return names.lunarplant_husk and names.purebrilliance and tags.veggie and tags.veggie >= 1.5 and not tags.meat 
    end,
    priority = 20,
    foodtype = FOODTYPE.VEGGIE,
    health = -20,
    hunger = 60.75,
    perishtime = 40,
    sanity = 50,
    --temperature = TUNING.HOT_FOOD_BONUS_TEMP,
    --temperatureduration = TUNING.FOOD_TEMP_AVERAGE,
    cooktime = 0.45, --0.45*20=
    --tags = {"pus"},
    floater = {"small", 0.1, 0.8},
    potlevel = "low",
    prefabs = {"buff_lunarplantbuff"}, -- 该料理被注册为预制物之前需要先加载的预制物
    oneat_desc = STRINGS.MOD_MONSTER_DISHS.COOKBOOK_DESC.PUSHEART_EGG, -- 烹饪指南中会显示的描述语
    oneatenfn = function(inst, eater) -- 食用后执行的函数，在此实现buff
        -- eater:AddDebuff("buff_electricattack", "buff_electricattack")
        eater:AddDebuff("buff_lunarplantbuff", "buff_lunarplantbuff")
        --eater:RemoveDebuff("healingsalve_acidbuff", "healingsalve_acidbuff")
    end,
    --card_def = {ingredient = {{ "slurtleslime", 1 }, { "glommerfuel", 1 }, { "bird_egg", 2 }}}, -- 将生成对应的食谱卡
    imagename = "brilliance_brigtshusk_ball", -- 贴图,不写则用prefab名
    atlasname = "images/inventoryimages/brilliance_brigtshusk_ball.xml", -- 图集,不写则用inventoryimages
    --cookbook_tex = "monster_meatballs", -- 烹饪指南中显示的图片名,不写则用prefab名
    --cookbook_atlas = "images/cookbooks/monster_meatballs.xml", -- 烹饪指南中显示的图片图集,不写则用inventoryimages

    lan = {
        -- noedible = true,
        -- nostackable = true,
        -- nospiced = true,
        functional_medal_cook_certificate_consume = 5
    },
    
    -- isMasterfood = true, -- 是否大厨料理
    -- maxstacksize = 40, -- 最大堆叠数量 不清楚的童鞋不要填这一项
    -- onperishreplacement = nil, -- 腐烂产物，默认为腐烂物
    -- perishfn = nil, -- 腐烂时的回调函数

}

-- -----------------------------------------------------------------------------
--                                    巨兽系列                                      
-- -----------------------------------------------------------------------------

-- ---------------------------------- 眼布丁 -------------------------------------
dishes.eyebudding = {
    test = function(cooker, names, tags) -- 料理的测试函数，条件进行数值比较前必须判空
        return names.deerclops_eyeball == 1 and tags.sweetener and tags.dairy and not tags.inedible
    end,
    weight = 5, -- 食谱权重
    priority = 20, -- @Runar: 料理优先级，严格的测试函数配合设定合理的料理优先级才能铸就好的料理。无端99还条件简单的无疑是给自己和其他模组添麻烦
    foodtype = FOODTYPE.GOODIES, -- 食物类型
    perishtime = 15, --腐烂时间/天
    hunger = 125,
    sanity = 5,
    health = 100,
    cooktime = .65, -- 烹饪时间/s
    floater = {'med', nil, 0.55}, -- 设置料理漂浮水面的数据
    potlevel = "high", -- 动画在烹饪锅的位置高低,建议一个mod中所有料理固定一个值
    prefabs = { "buff_ghostvision_buff" }, -- 该料理被注册为预制物之前需要先加载的预制物
    tags = {"epicdish","goodies"}, -- 将被添加到预制物的tags
    oneat_desc = STRINGS.MOD_MONSTER_DISHS.COOKBOOK_DESC.EYEBUDDING, -- 烹饪指南中会显示的描述语
    oneatenfn = function(inst, eater) -- 食用后执行的函数，在此实现buff
        eater:AddDebuff("buff_eyeballvision_buff", "buff_eyeballvision_buff")
    end,
    -- card_def = {ingredient = {{ "potato", 3 }, { "butter", 1 }}}, -- 将生成对应的食谱卡
    imagename = "eyebudding", -- 贴图,不写则用prefab名
    atlasname = "images/inventoryimages/eyebudding.xml", -- 图集,不写则用inventoryimages
    --cookbook_tex = "eyebudding", -- 烹饪指南中显示的图片名,不写则用prefab名
    --cookbook_atlas = "images/cookbooks/eyebudding.xml", -- 烹饪指南中显示的图片图集,不写则用inventoryimages

    lan = {
        -- noedible = true,
        -- nostackable = true,
        -- nospiced = true,
        functional_medal_cook_certificate_consume = 20
    },
    isMasterfood = true, -- 是否大厨料理
    --epicdish = true
    -- maxstacksize = 40, -- 最大堆叠数量 不清楚的童鞋不要填这一项
    onperishreplacement = "deerclops_eyeball", -- 腐烂产物，默认为腐烂物
    -- perishfn = nil, -- 腐烂时的回调函数
}
-- ----------------------------------- 眼淇淋 -------------------------------------
dishes.eyescream = {
    test = function(cooker, names, tags) -- 料理的测试函数，条件进行数值比较前必须判空
        return names.deerclops_eyeball == 2 and tags.dairy and tags.frozen and not tags.veggie and not tags.inedible and not tags.egg
    end,
    weight = 5, -- 食谱权重
    priority = 21, -- @Runar: 料理优先级，严格的测试函数配合设定合理的料理优先级才能铸就好的料理。无端99还条件简单的无疑是给自己和其他模组添麻烦
    foodtype = FOODTYPE.GOODIES, -- 食物类型
    perishtime = 40, --腐烂时间/天
    hunger = 250,
    sanity = 15,
    health = 200,
    cooktime = .25, -- 烹饪时间/s
    temperature = TUNING.COLD_FOOD_BONUS_TEMP*2,
	temperatureduration = TUNING.FOOD_TEMP_LONG*160,--2400秒，也就是5天
    floater = {"small", nil, nil}, -- 设置料理漂浮水面的数据
    potlevel = "low", -- 动画在烹饪锅的位置高低,建议一个mod中所有料理固定一个值
    prefabs = { "buff_ghostvision_buff" }, -- 该料理被注册为预制物之前需要先加载的预制物
    tags = {"epicdish","goodies"}, -- 将被添加到预制物的tags
    oneat_desc = STRINGS.MOD_MONSTER_DISHS.COOKBOOK_DESC.EYEBUDDING, -- 烹饪指南中会显示的描述语
    oneatenfn = function(inst, eater) -- 食用后执行的函数，在此实现buff
        eater:AddDebuff("buff_eyeballvision_buff", "buff_eyeballvision_buff")
    end,
    -- card_def = {ingredient = {{ "potato", 3 }, { "butter", 1 }}}, -- 将生成对应的食谱卡
    imagename = "eyescream", -- 贴图,不写则用prefab名
    atlasname = "images/inventoryimages/eyescream.xml", -- 图集,不写则用inventoryimages
    --cookbook_tex = "eyebudding", -- 烹饪指南中显示的图片名,不写则用prefab名
    --cookbook_atlas = "images/cookbooks/eyebudding.xml", -- 烹饪指南中显示的图片图集,不写则用inventoryimages

    lan = {
        -- noedible = true,
        -- nostackable = true,
        -- nospiced = true,
        functional_medal_cook_certificate_consume = 20
    },
    isMasterfood = true, -- 是否大厨料理
    --epicdish = true
    -- maxstacksize = 40, -- 最大堆叠数量 不清楚的童鞋不要填这一项
    onperishreplacement = "deerclops_eyeball", -- 腐烂产物，默认为腐烂物
    perishfn = function (inst)
        local x, y, z = inst.Transform:GetWorldPosition()
        local eyeball = SpawnPrefab("deerclops_eyeball")
        
            eyeball.Transform:SetPosition(x, y, z)

        --inst:Remove() -- 移除原物品
    end, -- 腐烂时的回调函数
}
-- ---------------------------------- 麻辣熔蛋 -------------------------------------
dishes.spicy_lavaegg = {
    test = function(cooker, names, tags) -- 料理的测试函数，条件进行数值比较前必须判空
        return names.lavae_egg and names.lavae_egg >= 1 and (names.pepper or names.pepper_cooked) and (names.pepper or names.pepper_cooked) >=1 and not tags.inedible and not tags.frozen
    end,
    weight = 5, -- 食谱权重
    priority = 21, -- 优先级 比填馅辣椒大1
    foodtype = FOODTYPE.GOODIES, -- 食物类型
    perishtime = 40, --腐烂时间/天
    hunger = 46.9, --9.38*5
    sanity = -5,
    health = -20,
    cooktime = 0.75, -- 烹饪时间/s
    temperature = TUNING.HOT_FOOD_BONUS_TEMP*2,
	temperatureduration = TUNING.FOOD_TEMP_LONG*160,--2400秒，也就是5天
    floater = {"med", nil, 0.7}, -- 设置料理漂浮水面的数据
    potlevel = "med", -- 动画在烹饪锅的位置高低,建议一个mod中所有料理固定一个值
    prefabs = {"buff_spicy_lavaegg_buff"}, -- 该料理被注册为预制物之前需要先加载的预制物
    tags = {"epicdish","goodies"}, -- 将被添加到预制物的tags
    oneat_desc = STRINGS.MOD_MONSTER_DISHS.COOKBOOK_DESC.SPICY_LAVAEGG, -- 烹饪指南中会显示的描述语
    oneatenfn = function(inst, eater) -- 食用后执行的函数，在此实现buff
        eater:AddDebuff("buff_spicy_lavaegg_buff", "buff_spicy_lavaegg_buff")
    end,
    card_def = {ingredient = {{ "lavae_egg", 1 }, { "pepper", 3 }}}, -- 将生成对应的食谱卡
    imagename = "spicy_lavaegg", -- 贴图,不写则用prefab名
    atlasname = "images/inventoryimages/spicy_lavaegg.xml", -- 图集,不写则用inventoryimages
    --cookbook_tex = "eyebudding", -- 烹饪指南中显示的图片名,不写则用prefab名
    --cookbook_atlas = "images/cookbooks/eyebudding.xml", -- 烹饪指南中显示的图片图集,不写则用inventoryimages

    lan = {
        -- noedible = true,
        -- nostackable = true,
        -- nospiced = true,
        functional_medal_cook_certificate_consume = 20
    },
    isMasterfood = true, -- 是否大厨料理
    --epicdish = true
    -- maxstacksize = 40, -- 最大堆叠数量 不清楚的童鞋不要填这一项
    -- onperishreplacement = nil, -- 腐烂产物，默认为腐烂物
    -- perishfn = nil, -- 腐烂时的回调函数
}
-- ---------------------------------- 便携火炉 -------------------------------------
dishes.portable_dragonfly_furnace = {
    test = function(cooker, names, tags) -- 料理的测试函数，条件进行数值比较前必须判空
        return names.dragon_scales and names.dragon_scales == 2 and names.charcoal and names.charcoal == 1 and names.redgem and names.redgem == 1 and not tags.frozen
    end,
    weight = 5, -- 食谱权重
    priority = 21, -- 优先级 比填馅辣椒大1
    foodtype = FOODTYPE.GOODIES, -- 食物类型
    perishtime = 0, --腐烂时间/天
    hunger = 65,
    sanity = -25,
    health = -20,
    cooktime = 1, -- 烹饪时间/s
    temperature = TUNING.HOT_FOOD_BONUS_TEMP*2,
	temperatureduration = TUNING.FOOD_TEMP_LONG*160,--2400秒，也就是5天
    floater = {"small", nil, nil}, -- 设置料理漂浮水面的数据
    potlevel = "med", -- 动画在烹饪锅的位置高低,建议一个mod中所有料理固定一个值
    --prefabs = {"buff_spicy_lavaegg_buff"}, -- 该料理被注册为预制物之前需要先加载的预制物
    tags = {"epicdish","goodies"}, -- 将被添加到预制物的tags
    oneat_desc = STRINGS.UI.COOKBOOK.FOOD_EFFECTS_HOT_FOOD, -- 烹饪指南中会显示的描述语
    oneatenfn = function(inst, eater) -- 食用后执行的函数，在此实现buff
        eater:RemoveDebuff("firenettle_toxin", "firenettle_toxin")
        eater:AddDebuff("buff_firenettle_toxin_buff", "buff_firenettle_toxin_buff")
    end,
    --card_def = {ingredient = {{ "lavae_egg", 1 }, { "pepper", 3 }}}, -- 将生成对应的食谱卡
    imagename = "portable_dragonfly_furnace", -- 贴图,不写则用prefab名
    atlasname = "images/inventoryimages/portable_dragonfly_furnace.xml", -- 图集,不写则用inventoryimages
    --cookbook_tex = "eyebudding", -- 烹饪指南中显示的图片名,不写则用prefab名
    --cookbook_atlas = "images/cookbooks/eyebudding.xml", -- 烹饪指南中显示的图片图集,不写则用inventoryimages

    lan = {
        -- noedible = true,
        -- nostackable = true,
        -- nospiced = true,
        noburnable = true,
        functional_medal_cook_certificate_consume = 20
    },
    isMasterfood = true, -- 是否大厨料理
    --epicdish = true
    --maxstacksize = 10, -- 最大堆叠数量 不清楚的童鞋不要填这一项
    -- onperishreplacement = nil, -- 腐烂产物，默认为腐烂物
    -- perishfn = nil, -- 腐烂时的回调函数
}

-- ---------------------------------- 便携冰炉 -------------------------------------
dishes.portable_dragonfall_furnace = {
    test = function(cooker, names, tags) -- 料理的测试函数，条件进行数值比较前必须判空
        return names.dragon_scales and names.dragon_scales == 2 and names.bluegem and names.bluegem == 1 and names.nitre and names.nitre == 1 and not names.charcoal
    end,
    weight = 5, -- 食谱权重
    priority = 21, -- 优先级 比填馅辣椒大1
    foodtype = FOODTYPE.GOODIES, -- 食物类型
    perishtime = 0, --腐烂时间/天
    hunger = 65,
    sanity = -25,
    health = -20,
    cooktime = 1, -- 烹饪时间/s
    temperature = TUNING.COLD_FOOD_BONUS_TEMP*2,
	temperatureduration = TUNING.FOOD_TEMP_LONG*160,--2400秒，也就是5天
    floater = {"small", nil, nil}, -- 设置料理漂浮水面的数据
    potlevel = "med", -- 动画在烹饪锅的位置高低,建议一个mod中所有料理固定一个值
    --prefabs = {"buff_spicy_lavaegg_buff"}, -- 该料理被注册为预制物之前需要先加载的预制物
    tags = {"epicdish","goodies"}, -- 将被添加到预制物的tags
    oneat_desc = STRINGS.UI.COOKBOOK.FOOD_EFFECTS_COLD_FOOD, -- 烹饪指南中会显示的描述语
    oneatenfn = function(inst, eater) -- 食用后执行的函数，在此实现buff
        eater:RemoveDebuff("firenettle_toxin", "firenettle_toxin")
        --eater:AddDebuff("buff_firenettle_toxin_buff", "buff_firenettle_toxin_buff")
    end,
    --card_def = {ingredient = {{ "lavae_egg", 1 }, { "pepper", 3 }}}, -- 将生成对应的食谱卡
    imagename = "portable_dragonfall_furnace", -- 贴图,不写则用prefab名
    atlasname = "images/inventoryimages/portable_dragonfall_furnace.xml", -- 图集,不写则用inventoryimages
    --cookbook_tex = "eyebudding", -- 烹饪指南中显示的图片名,不写则用prefab名
    --cookbook_atlas = "images/cookbooks/eyebudding.xml", -- 烹饪指南中显示的图片图集,不写则用inventoryimages

    lan = {
        -- noedible = true,
        -- nostackable = true,
        -- nospiced = true,
        noburnable = true,
        functional_medal_cook_certificate_consume = 20
    },
    isMasterfood = true, -- 是否大厨料理
    --epicdish = true
    --maxstacksize = 10, -- 最大堆叠数量 不清楚的童鞋不要填这一项
    -- onperishreplacement = nil, -- 腐烂产物，默认为腐烂物
    -- perishfn = nil, -- 腐烂时的回调函数
}
-- -----------------------------------------------------------------------------

-- -----------------------------------------------------------------------------
--                                   联动篇！！！                                     
-- -----------------------------------------------------------------------------
dishes.blood_antler_cake = {
    test = function(cooker, names, tags) -- 料理的测试函数，条件进行数值比较前必须判空
        return names.deer_antler1 and names.deer_antler1 == 1 
                and names.gallop_reviver and names.gallop_reviver == 1 and tags.egg and tags.dairy
                and not tags.veggie and not tags.fish
    end,
    weight = 5, -- 食谱权重
    priority = 21, -- 优先级 比填馅辣椒大1
    foodtype = FOODTYPE.MEAT, -- 食物类型
    perishtime = 10, --腐烂时间/天
    hunger = 40,
    sanity = -20,
    health = 150,
    cooktime = 2,
    --temperature = TUNING.COLD_FOOD_BONUS_TEMP*2,
	--temperatureduration = TUNING.FOOD_TEMP_LONG*160,--2400秒，也就是5天
    floater = {"small", nil, nil}, -- 设置料理漂浮水面的数据
    potlevel = "med", -- 动画在烹饪锅的位置高低,建议一个mod中所有料理固定一个值
    prefabs = {"buff_healthdeductionbuff"}, -- 该料理被注册为预制物之前需要先加载的预制物
    tags = {"gallop"}, -- 将被添加到预制物的tags
    oneat_desc = "回复生命然后扣除生命", -- 烹饪指南中会显示的描述语
    oneatenfn = function(inst, eater) -- 食用后执行的函数，在此实现buff
        --eater:RemoveDebuff("firenettle_toxin", "firenettle_toxin")
        eater:AddDebuff("buff_healthdeductionbuff", "buff_healthdeductionbuff")
    end,
    onpreeatfn = function(inst, eater)
        inst.healamount = -1
        if eater.components.health ~= nil then
            eater.components.health:DeltaPenalty(inst.healamount)
            return true
        end
    end,
    --card_def = {ingredient = {{ "lavae_egg", 1 }, { "pepper", 3 }}}, -- 将生成对应的食谱卡
    imagename = "blood_antler_cake", -- 贴图,不写则用prefab名
    atlasname = "images/inventoryimages/blood_antler_cake.xml", -- 图集,不写则用inventoryimages
    --cookbook_tex = "eyebudding", -- 烹饪指南中显示的图片名,不写则用prefab名
    --cookbook_atlas = "images/cookbooks/eyebudding.xml", -- 烹饪指南中显示的图片图集,不写则用inventoryimages

    lan = {
        -- noedible = true,
        -- nostackable = true,
        -- nospiced = true,
        --noburnable = true,
        functional_medal_cook_certificate_consume = 10
    },
    --isMasterfood = true, -- 是否大厨料理
    --epicdish = true
    --maxstacksize = 10, -- 最大堆叠数量 不清楚的童鞋不要填这一项
    -- onperishreplacement = nil, -- 腐烂产物，默认为腐烂物
    -- perishfn = nil, -- 腐烂时的回调函数
}
dishes.webbert_dish_mp4 =
{
    test = function(cooker, names, tags) -- 料理的测试函数，条件进行数值比较前必须判空
    return names.monsterlasagna and names.monsterlasagna == 4 end,
    weight = 5, -- 食谱权重
    priority = 31, -- 优先级 比怪物鞑靼大
    foodtype = FOODTYPE.MEAT, -- 食物类型
    secondaryfoodtype = FOODTYPE.MONSTER,
    perishtime = 10, --腐烂时间/天
    hunger = 150,
    sanity = -80,
    health = -45,
    cooktime = .75, -- 烹饪时间/s
    --temperature = TUNING.COLD_FOOD_BONUS_TEMP*2,
    --temperatureduration = TUNING.FOOD_TEMP_LONG*160,--2400秒，也就是5天
    floater = {"med", nil, 0.58}, -- 设置料理漂浮水面的数据
    potlevel = "med", -- 动画在烹饪锅的位置高低,建议一个mod中所有料理固定一个值
    --prefabs = {"buff_healthdeductionbuff"}, -- 该料理被注册为预制物之前需要先加载的预制物
    tags = {"kumoko"}, -- 将被添加到预制物的tags
    oneat_desc = "无", -- 烹饪指南中会显示的描述语
    oneatenfn = function(inst, eater) -- 食用后执行的函数，在此实现buff
        --eater:RemoveDebuff("firenettle_toxin", "firenettle_toxin")
        --eater:AddDebuff("buff_healthdeductionbuff", "buff_healthdeductionbuff")
    end,
    --card_def = {ingredient = {{ "lavae_egg", 1 }, { "pepper", 3 }}}, -- 将生成对应的食谱卡
    imagename = "webbert_dish_mp4", -- 贴图,不写则用prefab名
    atlasname = "images/inventoryimages/webbert_dish_mp4.xml", -- 图集,不写则用inventoryimages
    --cookbook_tex = "eyebudding", -- 烹饪指南中显示的图片名,不写则用prefab名
    --cookbook_atlas = "images/cookbooks/eyebudding.xml", -- 烹饪指南中显示的图片图集,不写则用inventoryimages
    -- 需要某个 TUNING 标志开启
    --require_tuning = "KUMOKO_YES",

    lan = {
        -- noedible = true,
        -- nostackable = true,
        -- nospiced = true,
        --noburnable = true,
        functional_medal_cook_certificate_consume = 5,
        functional_medal_justice_certificate_consume = 25
    },
    --isMasterfood = true, -- 是否大厨料理
    --epicdish = true
    --maxstacksize = 10, -- 最大堆叠数量 不清楚的童鞋不要填这一项
    -- onperishreplacement = nil, -- 腐烂产物，默认为腐烂物
    -- perishfn = nil, -- 腐烂时的回调函数
}
dishes.webbert_dish_mp =
{
    test = function(cooker, names, tags) -- 料理的测试函数，条件进行数值比较前必须判空
    return names.webbert_dish_mp4 and names.webbert_dish_mp4 == 2 and names.monsterlasagna and names.monsterlasagna == 2 end,
    weight = 5, -- 食谱权重
    priority = 31, -- 优先级 比怪物鞑靼大
    foodtype = FOODTYPE.MEAT, -- 食物类型
    secondaryfoodtype = FOODTYPE.MONSTER,
    perishtime = 10, --腐烂时间/天
    hunger = 375,
    sanity = -200,
    health = -75,
    cooktime = 1, -- 烹饪时间/s
    --temperature = TUNING.COLD_FOOD_BONUS_TEMP*2,
    --temperatureduration = TUNING.FOOD_TEMP_LONG*160,--2400秒，也就是5天
    floater = {"med", nil, 0.58}, -- 设置料理漂浮水面的数据
    potlevel = "med", -- 动画在烹饪锅的位置高低,建议一个mod中所有料理固定一个值
    --prefabs = {"buff_healthdeductionbuff"}, -- 该料理被注册为预制物之前需要先加载的预制物
    tags = {"kumoko"}, -- 将被添加到预制物的tags
    oneat_desc = "无", -- 烹饪指南中会显示的描述语
    oneatenfn = function(inst, eater) -- 食用后执行的函数，在此实现buff
        --eater:RemoveDebuff("firenettle_toxin", "firenettle_toxin")
        --eater:AddDebuff("buff_healthdeductionbuff", "buff_healthdeductionbuff")
    end,
    --card_def = {ingredient = {{ "lavae_egg", 1 }, { "pepper", 3 }}}, -- 将生成对应的食谱卡
    imagename = "webbert_dish_mp", -- 贴图,不写则用prefab名
    atlasname = "images/inventoryimages/webbert_dish_mp.xml", -- 图集,不写则用inventoryimages
    --cookbook_tex = "eyebudding", -- 烹饪指南中显示的图片名,不写则用prefab名
    --cookbook_atlas = "images/cookbooks/eyebudding.xml", -- 烹饪指南中显示的图片图集,不写则用inventoryimages
    -- 需要某个 TUNING 标志开启
    --require_tuning = "KUMOKO_YES",

    lan = {
        -- noedible = true,
        -- nostackable = true,
        -- nospiced = true,
        --noburnable = true,
        functional_medal_cook_certificate_consume = 10,
        functional_medal_justice_certificate_consume = 65
    },
    --isMasterfood = true, -- 是否大厨料理
    --epicdish = true
    --maxstacksize = 10, -- 最大堆叠数量 不清楚的童鞋不要填这一项
    -- onperishreplacement = nil, -- 腐烂产物，默认为腐烂物
    -- perishfn = nil, -- 腐烂时的回调函数
}
for k, v in pairs(dishes) do
    v.name = k -- 设置料理名
    v.basename = k -- 设置调味料理基础名
    v.weight = v.weight or 1 -- 设置料理权重
    v.priority = v.priority or 0 -- 设置料理优先级
    v.perishtime = (v.perishtime or 3)*480
    v.cooktime = (v.cooktime or .75)
    v.potlevel = v.potlevel or 'low' -- 贴图相对位置 
    v.overridebuild = v.overridebuild or k -- 设置料理锅上动画（贴图）所在的build压缩包（有时build名不一定为压缩包名）
    v.floater = v.floater or { "small", .05, .7 } -- 设置料理漂浮数据
    v.mod = true -- 确定为模组料理便于本模组内进行调味处理，换个名也可
    v.cookbook_tex = (v.cookbook_tex or k) .. '.tex' -- 烹饪指南tex名，不设置则为prefab名
    v.cookbook_atlas = v.cookbook_atlas or ("images/inventoryimages/" .. k .. ".xml") -- 烹饪指南图集
    -- v.cookbook_catogory = "mod" -- 料理在烹饪指南中所处的目录。后续定义中被确认为模组料理，写了大概率不生效
    v.imagename = v.imagename or k -- 用于prefab中设置贴图名
    v.atlasname = v.atlasname or ("images/inventoryimages/" .. k .. ".xml") -- 用于指定库存贴图图集
    v.oneat_desc = v.oneat_desc or STRINGS.NAMES[string.upper(k)] or k -- 添加描述

    
    v.lan = v.lan or {}
    v.lan.noedible = v.lan.noedible or false
    v.lan.nostackable = v.lan.nostackable or false
    v.lan.noperishable = v.lan.noperishable or false
    v.lan.nospiced = v.lan.nospiced or false
end

return dishes