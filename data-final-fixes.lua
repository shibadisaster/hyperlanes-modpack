-- Due to fuckery wuckery, we have certain mods (snouz this is your fault) that put their recipes in data-final-fixes. Cool.
local utils = require("__hyperlanes-modpack__/utils")


require("reworks.rocket-component-bonuses")


-- Arig + Muria combo tech
data.raw["technology"]["long-stack-inserter"].prerequisites = {
    "planetaris-silica-processing",
    "offworld-chlorine-compounds-production"
}
data.raw["technology"]["long-stack-inserter"].unit.ingredients = utils.t5_sp_arig_muria
data.raw["technology"]["long-stack-inserter"].unit.count = utils.t5_spcost_bigtech


-- Panglia unlock requirement
data.raw["technology"]["panglia_planet_discovery_panglia"].unit.ingredients = utils.t10_sp
data.raw["technology"]["panglia_planet_discovery_panglia"].unit.count = utils.t10_spcost_planet


-- Return inserter (retiered to Gleba reward)
data.raw["technology"]["return-inserter"].prerequisites = {"agricultural-science-pack"}
data.raw["technology"]["return-inserter"].unit.ingredients = table.deepcopy(utils.t3_sp_gleba)
data.raw["technology"]["return-inserter"].unit.count = utils.t3_spcost_bigtech


-- Why (for T6 combo tech)
data.raw["technology"]["planetaris-hyper-transport-belt"].prerequisites = {
    "planetaris-refraction-science-pack",
    "hyperlanes-computation-science-pack",
    "turbo-transport-belt"
}
data.raw["technology"]["planetaris-hyper-transport-belt"].unit.ingredients = utils.t7_sp
data.raw["technology"]["planetaris-hyper-transport-belt"].unit.count = utils.t6_spcost_bigtech


-- Make Rubia launch researches use broken quality materials
for index, category_name in ipairs(utils.launch_categories) do
    data.raw["technology"]["hyperlanes-launching-" .. category_name .. "-1"].research_trigger.item = {name = "yeet-" .. utils.resources_to_launch[category_name], quality = utils.quality_set[0], comparator = "="}
    data.raw["technology"]["hyperlanes-launching-" .. category_name .. "-2"].research_trigger.item = {name = "yeet-" .. utils.resources_to_launch[category_name], quality = utils.quality_set[0], comparator = "="}
    data.raw["technology"]["hyperlanes-launching-" .. category_name .. "-3"].research_trigger.item = {name = "yeet-" .. utils.resources_to_launch[category_name], quality = utils.quality_set[0], comparator = "="}
    data.raw["technology"]["hyperlanes-launching-" .. category_name .. "-4"].research_trigger.item = {name = "yeet-" .. utils.resources_to_launch[category_name], quality = utils.quality_set[0], comparator = "="}
    data.raw["technology"]["hyperlanes-launching-" .. category_name .. "-5"].research_trigger.item = {name = "yeet-" .. utils.resources_to_launch[category_name], quality = utils.quality_set[0], comparator = "="}
end


-- Data science
for index, science_name in ipairs(utils.data_analysis_sciences) do
    table.insert(data.raw["lab"]["neural_computer"].inputs, "hyperlanes-datacell-" .. science_name .. "-analyzed")
end


-- Tweak muluna datacell graphic slightly
data.raw["item"]["datacell-empty-astronomical-data"].icon = nil
data.raw["item"]["datacell-empty-astronomical-data"].icons = {
    {
        icon = "__Moshine__/graphics/icons/data/datacell-empty.png"
    },
    {
        icon = "__muluna-graphics__/graphics/icons/raw-astronomical-data.png",
        scale = 0.375,
        shift = {0, -2.5}
    },
}


-- Launch tech icons use yeet icons
-- for index, category_name in ipairs(utils.launch_categories) do
--     data.raw["technology"]["hyperlanes-launching-" .. category_name].icons[2].icon = data.raw["item"]["yeet-" .. utils.resources_to_launch[category_name]].icon
-- end


-- Cerysian science pack uses the #NewIcon!
-- data.raw["item"]["cerysian-science-pack"].icon = "__hyperlanes-modpack__/graphics/icons/radioactive-science-pack.png"
-- data.raw["technology"]["cerysian-science-pack"].icon = "__hyperlanes-modpack__/graphics/technology/radioactive-science-pack.png"


-- Arig stop it
data.raw["technology"]["promethium-science-pack"].prerequisites = {"hyperlanes-time-crystal"}


-- Thruster fuel productivity affects plasmafuel and fluorofuel
data.raw["technology"]["thruster-fuel-productivity"].effects = data.raw["technology"]["thruster-fuel-productivity"].effects or {}

table.insert(
    data.raw["technology"]["thruster-fuel-productivity"].effects,
    {
        type = "change-recipe-productivity",
        recipe = "plasmafuel",
        change = 0.10
    }
)

-- table.insert(data.raw["technology"]["hyperlanes-upcycling-q2-to-q3"].effects, {
--     type = "unlock-recipe",
--     recipe = asteroid_name .. "-upcycling-q2-to-q3"
-- })

table.insert(
    data.raw["technology"]["thruster-fuel-productivity"].effects,
    {
        type = "change-recipe-productivity",
        recipe = "fluorofuel",
        change = 0.10
    }
)


-- Fix barreling tech textures
-- data.raw["technology"]["hyperlanes-fuel-barreling"].icon = nil
-- data.raw["technology"]["hyperlanes-fuel-barreling"].icon_size = 64

data.raw["technology"]["hyperlanes-fuel-barreling"].icons = table.deepcopy(data.raw["recipe"]["empty-thruster-fuel-barrel"].icons)
data.raw["technology"]["hyperlanes-fuel-barreling"].icons[1].scale = 4.0
data.raw["technology"]["hyperlanes-fuel-barreling"].icons[2].scale = 4.0
data.raw["technology"]["hyperlanes-fuel-barreling"].icons[2].floating = true
data.raw["technology"]["hyperlanes-fuel-barreling"].icons[3].scale = 4.0
data.raw["technology"]["hyperlanes-fuel-barreling"].icons[3].floating = true
data.raw["technology"]["hyperlanes-fuel-barreling"].icons[4].scale = 1.75
data.raw["technology"]["hyperlanes-fuel-barreling"].icons[4].floating = true
data.raw["technology"]["hyperlanes-fuel-barreling"].icons[4].shift = {72, 64}

data.raw["technology"]["hyperlanes-booster-fuel-barreling"].icons = table.deepcopy(data.raw["recipe"]["empty-planet-crucible-thruster-fuel-barrel"].icons)
data.raw["technology"]["hyperlanes-booster-fuel-barreling"].icons[1].scale = 4.0
data.raw["technology"]["hyperlanes-booster-fuel-barreling"].icons[2].scale = 4.0
data.raw["technology"]["hyperlanes-booster-fuel-barreling"].icons[2].floating = true
data.raw["technology"]["hyperlanes-booster-fuel-barreling"].icons[3].scale = 4.0
data.raw["technology"]["hyperlanes-booster-fuel-barreling"].icons[3].floating = true
data.raw["technology"]["hyperlanes-booster-fuel-barreling"].icons[4].scale = 1.75
data.raw["technology"]["hyperlanes-booster-fuel-barreling"].icons[4].floating = true
data.raw["technology"]["hyperlanes-booster-fuel-barreling"].icons[4].shift = {72, 64}

data.raw["technology"]["hyperlanes-plasma-fuel-barreling"].icons = table.deepcopy(data.raw["recipe"]["empty-plasmafuel-barrel"].icons)
data.raw["technology"]["hyperlanes-plasma-fuel-barreling"].icons[1].scale = 4.0
data.raw["technology"]["hyperlanes-plasma-fuel-barreling"].icons[2].scale = 4.0
data.raw["technology"]["hyperlanes-plasma-fuel-barreling"].icons[2].floating = true
data.raw["technology"]["hyperlanes-plasma-fuel-barreling"].icons[3].scale = 4.0
data.raw["technology"]["hyperlanes-plasma-fuel-barreling"].icons[3].floating = true
data.raw["technology"]["hyperlanes-plasma-fuel-barreling"].icons[4].scale = 1.75
data.raw["technology"]["hyperlanes-plasma-fuel-barreling"].icons[4].floating = true
data.raw["technology"]["hyperlanes-plasma-fuel-barreling"].icons[4].shift = {72, 64}


-- Item descriptions
data.raw["item"]["agricultural-science-pack"].localised_description = nil
data.raw["item"]["acidworking-science-pack"].localised_description = nil
data.raw["item"]["planetaris-polishing-science-pack"].localised_description = nil
data.raw["item"]["planetaris-refraction-science-pack"].localised_description = nil
data.raw["item"]["promethium-science-pack"].localised_description = nil

-- Test/example
-- data.raw["item"]["steel-plate"].custom_tooltip_fields = {
--     {
--         name = "hell",
--         value = "40.0"
--     }
-- }