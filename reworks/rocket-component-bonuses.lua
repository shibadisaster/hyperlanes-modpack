local utils = require("__hyperlanes-modpack__/utils")


-- We do this in data-final-fixes so other mods can inject their prod bonuses into the base tech first


-- Change original tech icons
data.raw["technology"]["low-density-structure-productivity"].icons = {
    {
        icon = "__hyperlanes-modpack__/graphics/technology/empty.png",
        icon_size = 256
    },
    {
        icon = data.raw["technology"]["planet-discovery-vulcanus"].icons[1].icon,
        icon_size = 256,
        floating = true,
        tint = {0.75, 0.75, 0.75, 0.75},
    },
    {
        icon = "__space-age__/graphics/technology/low-density-structure-productivity.png",
        icon_size = 256,
        floating = true
    },
    data.raw["technology"]["steel-plate-productivity"].icons[2]
}

data.raw["technology"]["processing-unit-productivity"].icons = {
    {
        icon = "__hyperlanes-modpack__/graphics/technology/empty.png",
        icon_size = 256
    },
    {
        icon = data.raw["technology"]["planet-discovery-fulgora"].icons[1].icon,
        icon_size = 256,
        floating = true,
        tint = {0.75, 0.75, 0.75, 0.75},
    },
    {
        icon = "__space-age__/graphics/technology/processing-unit-productivity.png",
        icon_size = 256,
        floating = true
    },
    data.raw["technology"]["steel-plate-productivity"].icons[2]
}

data.raw["technology"]["rocket-fuel-productivity"].icons = {
    {
        icon = "__hyperlanes-modpack__/graphics/technology/empty.png",
        icon_size = 256
    },
    {
        icon = data.raw["technology"]["planet-discovery-gleba"].icons[1].icon,
        icon_size = 256,
        floating = true,
        tint = {0.75, 0.75, 0.75, 0.75},
    },
    {
        icon = "__space-age__/graphics/technology/rocket-fuel-productivity.png",
        icon_size = 256,
        floating = true
    },
    data.raw["technology"]["steel-plate-productivity"].icons[2]
}




-- Castra = LDS
local castra = table.deepcopy(data.raw["technology"]["low-density-structure-productivity"])
castra.name = "hyperlanes-castra-low-density-structure-productivity"
castra.prerequisites = {"battlefield-science-pack"}
castra.unit.ingredients = utils.t4_sp_castra
castra.unit.count_formula = "1.5^(L-1)*" .. utils.t4_spcost_tech
for index, effect in ipairs(castra.effects) do
    effect.change = 0.05
end
castra.icons = {
    {
        icon = "__hyperlanes-modpack__/graphics/technology/empty.png",
        icon_size = 256
    },
    {
        icon = data.raw["technology"]["planet-discovery-castra"].icons[1].icon,
        icon_size = 256,
        floating = true,
        tint = {0.75, 0.75, 0.75, 0.75},
    },
    {
        icon = "__space-age__/graphics/technology/low-density-structure-productivity.png",
        icon_size = 256,
        floating = true
    },
    data.raw["technology"]["steel-plate-productivity"].icons[2]
}
data:extend({castra})


-- Cerys = PU
local ce = table.deepcopy(data.raw["technology"]["processing-unit-productivity"])
ce.name = "hyperlanes-cerys-processing-unit-productivity"
ce.prerequisites = {"hyperlanes-radiation-science-pack"}
ce.unit.ingredients = utils.t4_sp_cerys_radiation
ce.unit.count_formula = "1.5^(L-1)*" .. utils.t4_spcost_tech
for index, effect in ipairs(ce.effects) do
    effect.change = 0.05
end
ce.icons = {
    {
        icon = "__hyperlanes-modpack__/graphics/technology/empty.png",
        icon_size = 256
    },
    {
        icon = data.raw["technology"]["moon-discovery-cerys"].icons[1].icon,
        icon_size = 256,
        floating = true,
        tint = {0.75, 0.75, 0.75, 0.75},
    },
    {
        icon = "__space-age__/graphics/technology/processing-unit-productivity.png",
        icon_size = 256,
        floating = true
    },
    data.raw["technology"]["steel-plate-productivity"].icons[2]
}
data:extend({ce})


-- Crucible = RF
local cr = table.deepcopy(data.raw["technology"]["rocket-fuel-productivity"])
cr.name = "hyperlanes-crucible-rocket-fuel-productivity"
cr.prerequisites = {"planet-crucible-science-pack"}
cr.unit.ingredients = utils.t4_sp_crucible
cr.unit.count_formula = "1.5^(L-1)*" .. utils.t4_spcost_tech
for index, effect in ipairs(cr.effects) do
    effect.change = 0.05
end
cr.icons = {
    {
        icon = "__hyperlanes-modpack__/graphics/technology/empty.png",
        icon_size = 256
    },
    {
        icon = data.raw["technology"]["planet-discovery-crucible"].icons[1].icon,
        icon_size = 256,
        floating = true,
        tint = {0.75, 0.75, 0.75, 0.75},
    },
    {
        icon = "__space-age__/graphics/technology/rocket-fuel-productivity.png",
        icon_size = 256,
        floating = true
    },
    data.raw["technology"]["steel-plate-productivity"].icons[2]
}
data:extend({cr})


-- Muluna = Thruster fuel/oxy
-- N/A


-- Arig = LDS
local ar = table.deepcopy(data.raw["technology"]["low-density-structure-productivity"])
ar.name = "hyperlanes-arig-low-density-structure-productivity"
ar.prerequisites = {"planetaris-compression-science"}
ar.unit.ingredients = utils.t5_sp_arig
ar.unit.count_formula = "1.5^(L-1)*" .. utils.t5_spcost_tech
for index, effect in ipairs(ar.effects) do
    effect.change = 0.05
end
ar.icons = {
    {
        icon = "__hyperlanes-modpack__/graphics/technology/empty.png",
        icon_size = 256
    },
    {
        icon = data.raw["technology"]["planet-discovery-arig"].icons[1].icon,
        icon_size = 256,
        floating = true,
        tint = {0.75, 0.75, 0.75, 0.75},
    },
    {
        icon = "__space-age__/graphics/technology/low-density-structure-productivity.png",
        icon_size = 256,
        floating = true
    },
    data.raw["technology"]["steel-plate-productivity"].icons[2]
}
data:extend({ar})


-- Muria = PU
local mu = table.deepcopy(data.raw["technology"]["processing-unit-productivity"])
mu.name = "hyperlanes-muria-processing-unit-productivity"
mu.prerequisites = {"acidworking-science-pack"}
mu.unit.ingredients = utils.t5_sp_muria
mu.unit.count_formula = "1.5^(L-1)*" .. utils.t5_spcost_tech
for index, effect in ipairs(mu.effects) do
    effect.change = 0.05
end
mu.icons = {
    {
        icon = "__hyperlanes-modpack__/graphics/technology/empty.png",
        icon_size = 256
    },
    {
        icon = data.raw["technology"]["planet-discovery-muria"].icons[2].icon,
        icon_size = 256,
        floating = true,
        tint = {0.75, 0.75, 0.75, 0.75},
    },
    {
        icon = "__space-age__/graphics/technology/processing-unit-productivity.png",
        icon_size = 256,
        floating = true
    },
    data.raw["technology"]["steel-plate-productivity"].icons[2]
}
data:extend({mu})


-- Rubia = RF
local ru = table.deepcopy(data.raw["technology"]["rocket-fuel-productivity"])
ru.name = "hyperlanes-rubia-rocket-fuel-productivity"
ru.prerequisites = {"craptonite-processing"}
ru.unit.ingredients = utils.t5_sp_rubia
ru.unit.count_formula = "1.5^(L-1)*" .. utils.t5_spcost_tech
for index, effect in ipairs(ru.effects) do
    effect.change = 0.05
end
ru.icons = {
    {
        icon = "__hyperlanes-modpack__/graphics/technology/empty.png",
        icon_size = 256
    },
    {
        icon = data.raw["technology"]["planet-discovery-rubia"].icons[1].icon,
        icon_size = 256,
        floating = true,
        tint = {0.75, 0.75, 0.75, 0.75},
    },
    {
        icon = "__space-age__/graphics/technology/rocket-fuel-productivity.png",
        icon_size = 256,
        floating = true
    },
    data.raw["technology"]["steel-plate-productivity"].icons[2]
}
data:extend({ru})


-- Hyarion = Rocket part
local hy = table.deepcopy(data.raw["technology"]["rocket-part-productivity-aquilo"])
hy.name = "hyperlanes-hyarion-rocket-part-productivity"
hy.prerequisites = {"planetaris-refraction-science-pack"}
hy.unit.ingredients = utils.t6_sp_hyarion_refraction
hy.unit.count_formula = "1.5^(L-1)*" .. utils.t6_spcost_tech
for index, effect in ipairs(hy.effects) do
    effect.change = 0.05
end
hy.icons = {
    {
        icon = "__hyperlanes-modpack__/graphics/technology/empty.png",
        icon_size = 256
    },
    {
        icon = data.raw["technology"]["planet-discovery-hyarion"].icons[1].icon,
        icon_size = 256,
        floating = true,
        tint = {0.75, 0.75, 0.75, 0.75},
    },
    {
        icon = "__space-age__/graphics/technology/rocket-part-productivity.png",
        icon_size = 256,
        floating = true
    },
    data.raw["technology"]["steel-plate-productivity"].icons[2]
}
data:extend({hy})


-- Moshine = Rocket part
local mo = table.deepcopy(data.raw["technology"]["rocket-part-productivity-aquilo"])
mo.name = "hyperlanes-moshine-rocket-part-productivity"
mo.prerequisites = {"hyperlanes-computation-science-pack"}
mo.unit.ingredients = utils.t6_sp_moshine
mo.unit.count_formula = "1.5^(L-1)*" .. utils.t6_spcost_tech
for index, effect in ipairs(mo.effects) do
    effect.change = 0.05
end
mo.icons = {
    {
        icon = "__hyperlanes-modpack__/graphics/technology/empty.png",
        icon_size = 256
    },
    {
        icon = data.raw["technology"]["planet-discovery-moshine"].icons[1].icon,
        icon_size = 256,
        floating = true,
        tint = {0.75, 0.75, 0.75, 0.75},
    },
    {
        icon = "__space-age__/graphics/technology/rocket-part-productivity.png",
        icon_size = 256,
        floating = true
    },
    data.raw["technology"]["steel-plate-productivity"].icons[2]
}
data:extend({mo})


-- Aquilo = Rocket part
for index, effect in ipairs(data.raw["technology"]["rocket-part-productivity-aquilo"].effects) do
    effect.change = 0.05
end
data.raw["technology"]["rocket-part-productivity-aquilo"].icons = {
    {
        icon = "__hyperlanes-modpack__/graphics/technology/empty.png",
        icon_size = 256
    },
    {
        icon = data.raw["technology"]["planet-discovery-aquilo"].icons[1].icon,
        icon_size = 256,
        floating = true,
        tint = {0.75, 0.75, 0.75, 0.75},
    },
    {
        icon = "__space-age__/graphics/technology/rocket-part-productivity.png",
        icon_size = 256,
        floating = true
    },
    data.raw["technology"]["steel-plate-productivity"].icons[2]
}


-- Maraxsis = Rocket part
local ma = table.deepcopy(data.raw["technology"]["rocket-part-productivity-aquilo"])
ma.name = "hyperlanes-maraxsis-rocket-part-productivity"
ma.prerequisites = {"hydraulic-science-pack"}
ma.unit.ingredients = utils.t7_sp_maraxsis
ma.unit.count_formula = "1.5^(L-1)*" .. utils.t7_spcost_tech
for index, effect in ipairs(ma.effects) do
    effect.change = 0.05
end
ma.icons = {
    {
        icon = "__hyperlanes-modpack__/graphics/technology/empty.png",
        icon_size = 256
    },
    {
        icon = data.raw["technology"]["planet-discovery-maraxsis"].icons[1].icon,
        icon_size = 256,
        floating = true,
        tint = {0.75, 0.75, 0.75, 0.75},
    },
    {
        icon = "__space-age__/graphics/technology/rocket-part-productivity.png",
        icon_size = 256,
        floating = true
    },
    data.raw["technology"]["steel-plate-productivity"].icons[2]
}
data:extend({ma})


-- Paracelsin = Science prod
local pa = {
    type = "technology",
    name = "hyperlanes-paracelsin-science-productivity",
    icons = {
        {
            icon = "__hyperlanes-modpack__/graphics/technology/empty.png",
            icon_size = 256
        },
        {
            icon = data.raw["technology"]["planet-discovery-paracelsin"].icons[2].icon,
            icon_size = 256,
            floating = true,
            tint = {0.75, 0.75, 0.75, 0.75},
        },
        {
            icon = data.raw["technology"]["logistic-science-pack"].icon,
            icon_size = 256,
            floating = true,
            scale = 0.250,
            shift = {-24, -16}
        },
        {
            icon = data.raw["technology"]["chemical-science-pack"].icon,
            icon_size = 256,
            floating = true,
            scale = 0.250,
            shift = {24, -16}
        },
        {
            icon = data.raw["technology"]["automation-science-pack"].icon,
            icon_size = 256,
            floating = true,
            scale = 0.375
        },
        data.raw["technology"]["steel-plate-productivity"].icons[2]
    },
    effects = {},
    unit =
    {
        count_formula = "1.5^(L-1)*" .. utils.t8_spcost_tech,
        ingredients = utils.t8_sp_paracelsin,
        time = 60
    },
    prerequisites = {"galvanization-science-pack"},
    max_level = "infinite"
}

for index, recipe_name in ipairs(utils.science_recipes) do
    table.insert(pa.effects, {
        type = "change-recipe-productivity",
        recipe = recipe_name,
        change = 0.05
    })
end

data:extend({pa})


-- Tellus = Science prod
local te = {
    type = "technology",
    name = "hyperlanes-tellus-science-productivity",
    icons = {
        {
            icon = "__hyperlanes-modpack__/graphics/technology/empty.png",
            icon_size = 256
        },
        {
            icon = data.raw["technology"]["planet-discovery-tellus"].icons[1].icon,
            icon_size = 256,
            floating = true,
            tint = {0.75, 0.75, 0.75, 0.75},
        },
        {
            icon = data.raw["technology"]["logistic-science-pack"].icon,
            icon_size = 256,
            floating = true,
            scale = 0.250,
            shift = {-24, -16}
        },
        {
            icon = data.raw["technology"]["chemical-science-pack"].icon,
            icon_size = 256,
            floating = true,
            scale = 0.250,
            shift = {24, -16}
        },
        {
            icon = data.raw["technology"]["automation-science-pack"].icon,
            icon_size = 256,
            floating = true,
            scale = 0.375
        },
        data.raw["technology"]["steel-plate-productivity"].icons[2]
    },
    effects = {},
    unit =
    {
        count_formula = "1.5^(L-1)*" .. utils.t8_spcost_tech,
        ingredients = utils.t8_sp_tellus_pathological,
        time = 60
    },
    prerequisites = {"planetaris-pathological-science-pack"},
    max_level = "infinite"
}

for index, recipe_name in ipairs(utils.science_recipes) do
    table.insert(te.effects, {
        type = "change-recipe-productivity",
        recipe = recipe_name,
        change = 0.05
    })
end

data:extend({te})


-- Vesta = Science prod
local ve = {
    type = "technology",
    name = "hyperlanes-vesta-science-productivity",
    icons = {
        {
            icon = "__hyperlanes-modpack__/graphics/technology/empty.png",
            icon_size = 256
        },
        {
            icon = data.raw["technology"]["planet-discovery-vesta"].icons[1].icon,
            icon_size = 256,
            floating = true,
            tint = {0.75, 0.75, 0.75, 0.75},
        },
        {
            icon = data.raw["technology"]["logistic-science-pack"].icon,
            icon_size = 256,
            floating = true,
            scale = 0.250,
            shift = {-24, -16}
        },
        {
            icon = data.raw["technology"]["chemical-science-pack"].icon,
            icon_size = 256,
            floating = true,
            scale = 0.250,
            shift = {24, -16}
        },
        {
            icon = data.raw["technology"]["automation-science-pack"].icon,
            icon_size = 256,
            floating = true,
            scale = 0.375
        },
        data.raw["technology"]["steel-plate-productivity"].icons[2]
    },
    effects = {},
    unit =
    {
        count_formula = "1.5^(L-1)*" .. utils.t8_spcost_tech,
        ingredients = utils.t8_sp_vesta,
        time = 60
    },
    prerequisites = {"s1_gas_manipulation_science_pack"},
    max_level = "infinite"
}

for index, recipe_name in ipairs(utils.science_recipes) do
    table.insert(ve.effects, {
        type = "change-recipe-productivity",
        recipe = recipe_name,
        change = 0.05
    })
end

data:extend({ve})


-- Carna = ???
local ca = {
    type = "technology",
    name = "hyperlanes-carna-lab-speed",
    icons = {
        {
            icon = "__hyperlanes-modpack__/graphics/technology/empty.png",
            icon_size = 256
        },
        {
            icon = data.raw["technology"]["planet-discovery-carna"].icons[1].icon,
            icon_size = 256,
            floating = true,
            tint = {0.75, 0.75, 0.75, 0.75},
        },
        {
            icon = data.raw["technology"]["research-speed-1"].icons[1].icon,
            icon_size = 256,
            floating = true
        },
        data.raw["technology"]["research-speed-1"].icons[2]
    },
    effects = {
        {
            type = "laboratory-speed",
            modifier = 1.00
        }
    },
    unit =
    {
        count_formula = "1.5^(L-1)*" .. utils.t9_spcost_tech,
        ingredients = utils.t9_sp_carna,
        time = 60
    },
    prerequisites = {"carnal-science-pack"},
    max_level = "infinite"
}

-- for index, recipe_name in ipairs(utils.science_recipes) do
--     table.insert(ca.effects, {
--         type = "change-recipe-productivity",
--         recipe = recipe_name,
--         change = 0.10
--     })
-- end

data:extend({ca})


-- Shattered planet = Research prod
-- N/A