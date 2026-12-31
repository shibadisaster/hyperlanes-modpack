local utils = require("__hyperlanes-modpack__/utils")


-- We do this in data-final-fixes so other mods can inject their prod bonuses into the base tech first


-- Castra = LDS
local rocket_component_tech_castra = table.deepcopy(data.raw["technology"]["low-density-structure-productivity"])
rocket_component_tech_castra.name = "hyperlanes-castra-low-density-structure-productivity"
rocket_component_tech_castra.prerequisites = {"battlefield-science-pack"}
rocket_component_tech_castra.unit.ingredients = utils.t4_sp_castra
rocket_component_tech_castra.unit.count_formula = "1.5^(L-1)*" .. utils.t4_spcost_tech
for index, effect in ipairs(rocket_component_tech_castra.effects) do
    effect.change = 0.05
end
data:extend({rocket_component_tech_castra})


-- Cerys = PU
local rocket_component_tech_cerys = table.deepcopy(data.raw["technology"]["processing-unit-productivity"])
rocket_component_tech_cerys.name = "hyperlanes-cerys-processing-unit-productivity"
rocket_component_tech_cerys.prerequisites = {"hyperlanes-radiation-science-pack"}
rocket_component_tech_cerys.unit.ingredients = utils.t4_sp_cerys_radiation
rocket_component_tech_cerys.unit.count_formula = "1.5^(L-1)*" .. utils.t4_spcost_tech
for index, effect in ipairs(rocket_component_tech_cerys.effects) do
    effect.change = 0.05
end
data:extend({rocket_component_tech_cerys})


-- Crucible = RF
local rocket_component_tech_crucible = table.deepcopy(data.raw["technology"]["rocket-fuel-productivity"])
rocket_component_tech_crucible.name = "hyperlanes-crucible-rocket-fuel-productivity"
rocket_component_tech_crucible.prerequisites = {"planet-crucible-science-pack"}
rocket_component_tech_crucible.unit.ingredients = utils.t4_sp_castra
rocket_component_tech_crucible.unit.count_formula = "1.5^(L-1)*" .. utils.t4_spcost_tech
for index, effect in ipairs(rocket_component_tech_crucible.effects) do
    effect.change = 0.05
end
data:extend({rocket_component_tech_crucible})


-- Muluna = Thruster fuel/oxy
-- N/A


-- Arig = LDS
local rocket_component_tech_arig = table.deepcopy(data.raw["technology"]["low-density-structure-productivity"])
rocket_component_tech_arig.name = "hyperlanes-arig-low-density-structure-productivity"
rocket_component_tech_arig.prerequisites = {"planetaris-compression-science"}
rocket_component_tech_arig.unit.ingredients = utils.t5_sp_arig
rocket_component_tech_arig.unit.count_formula = "1.5^(L-1)*" .. utils.t5_spcost_tech
for index, effect in ipairs(rocket_component_tech_arig.effects) do
    effect.change = 0.05
end
data:extend({rocket_component_tech_arig})


-- Muria = PU
local rocket_component_tech_muria = table.deepcopy(data.raw["technology"]["processing-unit-productivity"])
rocket_component_tech_muria.name = "hyperlanes-muria-processing-unit-productivity"
rocket_component_tech_muria.prerequisites = {"acidworking-science-pack"}
rocket_component_tech_muria.unit.ingredients = utils.t5_sp_muria
rocket_component_tech_muria.unit.count_formula = "1.5^(L-1)*" .. utils.t5_spcost_tech
for index, effect in ipairs(rocket_component_tech_muria.effects) do
    effect.change = 0.05
end
data:extend({rocket_component_tech_muria})


-- Rubia = RF
local ru = table.deepcopy(data.raw["technology"]["rocket-fuel-productivity"])
ru.name = "hyperlanes-rubia-rocket-fuel-productivity"
ru.prerequisites = {"craptonite-processing"}
ru.unit.ingredients = utils.t5_sp_rubia
ru.unit.count_formula = "1.5^(L-1)*" .. utils.t5_spcost_tech
for index, effect in ipairs(ru.effects) do
    effect.change = 0.05
end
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
data:extend({mo})


-- Aquilo = Rocket part
for index, effect in ipairs(data.raw["technology"]["rocket-part-productivity-aquilo"].effects) do
    effect.change = 0.05
end


-- Maraxsis = Rocket part
local ma = table.deepcopy(data.raw["technology"]["rocket-part-productivity-aquilo"])
ma.name = "hyperlanes-maraxsis-rocket-part-productivity"
ma.prerequisites = {"hydraulic-science-pack"}
ma.unit.ingredients = utils.t7_sp_maraxsis
ma.unit.count_formula = "1.5^(L-1)*" .. utils.t7_spcost_tech
for index, effect in ipairs(ma.effects) do
    effect.change = 0.05
end
data:extend({ma})


-- Paracelsin = Science prod
local pa = {
    type = "technology",
    name = "hyperlanes-paracelsin-science-productivity",
    icons = {
        {
            icon = "__hyperlanes-modpack__/graphics/technology/epp-tech-base.png",
            icon_size = 256
        },
        {
            icon = "__hyperlanes-modpack__/graphics/technology/bioslurry.png",
            icon_size = 256,
            floating = true
        }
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
            icon = "__hyperlanes-modpack__/graphics/technology/epp-tech-base.png",
            icon_size = 256
        },
        {
            icon = "__hyperlanes-modpack__/graphics/technology/bioslurry.png",
            icon_size = 256,
            floating = true
        }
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
            icon = "__hyperlanes-modpack__/graphics/technology/epp-tech-base.png",
            icon_size = 256
        },
        {
            icon = "__hyperlanes-modpack__/graphics/technology/bioslurry.png",
            icon_size = 256,
            floating = true
        }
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
            icon = "__hyperlanes-modpack__/graphics/technology/epp-tech-base.png",
            icon_size = 256
        },
        {
            icon = "__hyperlanes-modpack__/graphics/technology/bioslurry.png",
            icon_size = 256,
            floating = true
        }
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