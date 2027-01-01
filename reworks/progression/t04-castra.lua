local utils = require("__hyperlanes-modpack__/utils")


-- Fix Battlefield science pack
local item = table.deepcopy(data.raw["tool"]["battlefield-science-pack"])

item.type = "item"
item.durability = nil
item.durability_description_value = nil
item.durability_description_key = nil
item.infinite = nil

data.raw["tool"]["battlefield-science-pack"] = nil
data:extend({item})


-- Forge
data.raw["recipe"]["forge"].ingredients = {
    {type = "item", name = "assembling-machine-3", amount = 1},
    {type = "item", name = "tungsten-plate", amount = 50, quality_min = utils.quality_set[2]},
    {type = "item", name = "electric-engine-unit", amount = 50},
    {type = "item", name = "nickel-plate", amount = 100},
    {type = "item", name = "gunpowder", amount = 250},
}


-- Lithium battery uses Lithium brine
data.raw["recipe"]["lithium-battery"].ingredients = {
    {type = "item", name = "battery", amount = 5, quality_min = utils.quality_set[2]},
    {type = "item", name = "supercapacitor", amount = 10},
    {type = "fluid", name = "lithium-brine", amount = 100},
}
data.raw["recipe"]["lithium-battery"].categories = {"electromagnetics"}


-- Piercing rounds catalyzing
data.raw["recipe"]["piercing-rounds-catalyzing"].ingredients = {
    {type = "item", name = "copper-plate", amount = 2},
    {type = "item", name = "nickel-plate", amount = 3},
    {type = "item", name = "firearm-magazine", amount = 1},
}

data.raw["recipe"]["piercing-rounds-catalyzing"].results = {
    {type = "item", name = "piercing-rounds-magazine", amount = 1, quality_change = 1},
}


-- Military belts
data.raw["recipe"]["military-transport-belt"].ingredients = {
    {type = "item", name = "express-transport-belt", amount = 1},
    {type = "item", name = "nickel-plate", amount = 10},
    {type = "item", name = "castra-data", amount = 2},
    {type = "fluid", name = "lubricant", amount = 10},
}

data.raw["recipe"]["military-transport-belt"].results = {
    {type = "item", name = "military-transport-belt", amount = 1},
}

-- data.raw["transport-belt"]["military-transport-belt"].speed = 60.0 / 480.0

data.raw["recipe"]["military-underground-belt"].ingredients = {
    {type = "item", name = "express-underground-belt", amount = 2},
    {type = "item", name = "nickel-plate", amount = 20},
    {type = "item", name = "castra-data", amount = 4},
    {type = "fluid", name = "lubricant", amount = 10},
}

data.raw["recipe"]["military-splitter"].ingredients = {
    {type = "item", name = "express-splitter", amount = 1},
    {type = "item", name = "processing-unit", amount = 2},
    {type = "item", name = "nickel-plate", amount = 8},
    {type = "item", name = "castra-data", amount = 4},
    {type = "fluid", name = "lubricant", amount = 20},
}


-- ╒══════════╗ ╒═════════╗ ╒═════════╗ ╒════╗╒════╗ ╒═════════╗
-- │ ╓─┐  ╓─┐ ║ └┐  ╓───┐ ║ │  ╓────┐ ║ └┐  ╓╜└┐  ╓╜ │  ╓────┐ ║
-- └─╜ │  ║ └─╜  │  ║   └─╜ │  ║    └─╜  │  ║  │  ║  │  ║    └─╜
--     │  ║      │  ╚══╗    │  ║         │  ╚══╛  ║  │  ╚══════╗
--     │  ║      │  ╓──╜    │  ║         │  ╓──┐  ║  └──────┐  ║
--     │  ║      │  ║   ╒═╗ │  ║    ╒═╗  │  ║  │  ║  ╒═╗    │  ║
--    ╒╛  ╚╗    ╒╛  ╚═══╛ ║ │  ╚════╛ ║ ╒╛  ╚╗╒╛  ╚╗ │ ╚════╛  ║
--    └────╜    └─────────╜ └─────────╜ └────╜└────╜ └─────────╜

data.raw["technology"]["planet-discovery-castra"].prerequisites = {"hyperlanes-t4-epp"}
data.raw["technology"]["planet-discovery-castra"].unit.ingredients = utils.t4_sp
data.raw["technology"]["planet-discovery-castra"].unit.count = utils.t4_spcost_planet

data.raw["technology"]["battlefield-science-pack"].essential = true

data.raw["technology"]["advanced-nickel-processing"].unit.ingredients = utils.t4_sp_castra
data.raw["technology"]["advanced-nickel-processing"].unit.count = utils.t4_spcost_tech

data.raw["technology"]["atomic-bomb"].unit.ingredients = utils.t4_sp_castra
data.raw["technology"]["atomic-bomb"].unit.count = utils.t4_spcost_bigtech

data.raw["technology"]["carbon-fiber-wall"].unit.ingredients = utils.t4_sp_castra
data.raw["technology"]["carbon-fiber-wall"].unit.count = utils.t4_spcost_bigtech

data.raw["technology"]["castra-enemy-research"].unit.ingredients = utils.t4_sp_castra
data.raw["technology"]["castra-enemy-research"].unit.count = utils.t4_spcost_smalltech

data.raw["technology"]["combat-roboport"].unit.ingredients = utils.t4_sp_castra
data.raw["technology"]["combat-roboport"].unit.count = utils.t4_spcost_bigtech

data.raw["technology"]["holmium-catalyzing"].unit.ingredients = utils.t4_sp_castra
data.raw["technology"]["holmium-catalyzing"].unit.count = utils.t4_spcost_bigtech

data.raw["technology"]["follower-robot-count-1"].unit.ingredients = utils.t4_sp_castra
data.raw["technology"]["follower-robot-count-2"].unit.ingredients = utils.t4_sp_castra
data.raw["technology"]["follower-robot-count-3"].unit.ingredients = utils.t4_sp_castra
data.raw["technology"]["follower-robot-count-4"].unit.ingredients = utils.t4_sp_castra
data.raw["technology"]["follower-robot-count-5"].unit.ingredients = utils.t4_sp_castra

data.raw["technology"]["refined-flammables-1"].unit.ingredients = utils.t4_sp_castra
data.raw["technology"]["refined-flammables-2"].unit.ingredients = utils.t4_sp_castra
data.raw["technology"]["refined-flammables-3"].unit.ingredients = utils.t4_sp_castra
data.raw["technology"]["refined-flammables-4"].unit.ingredients = utils.t4_sp_castra
data.raw["technology"]["refined-flammables-5"].unit.ingredients = utils.t4_sp_castra
data.raw["technology"]["refined-flammables-6"].unit.ingredients = utils.t4_sp_castra
data.raw["technology"]["refined-flammables-7"].unit.ingredients = utils.t4_sp_castra

-- Lithium battery tech moved to combo tech with Cerys

data.raw["technology"]["physical-ammo-productivity"].prerequisites = {"battlefield-science-pack"}
data.raw["technology"]["physical-ammo-productivity"].unit.ingredients = utils.t4_sp_castra
data.raw["technology"]["physical-ammo-productivity"].unit.count_formula = "1.5^(L-1)*" .. utils.t4_spcost_tech

data.raw["technology"]["engine-productivity"].unit.ingredients = utils.t4_sp_castra
data.raw["technology"]["engine-productivity"].unit.count_formula = "1.5^(L-1)*" .. utils.t4_spcost_tech

data.raw["technology"]["jammer-radar"].unit.ingredients = utils.t4_sp_castra
data.raw["technology"]["jammer-radar"].unit.count = utils.t4_spcost_bigtech

data.raw["technology"]["explosive-ammo-productivity"].unit.ingredients = utils.t4_sp_castra
data.raw["technology"]["explosive-ammo-productivity"].unit.count_formula = "1.5^(L-1)*" .. utils.t4_spcost_tech

data.raw["technology"]["special-ammo-productivity"].unit.ingredients = utils.t4_sp_castra
data.raw["technology"]["special-ammo-productivity"].unit.count_formula = "1.5^(L-1)*" .. utils.t4_spcost_tech

data.raw["technology"]["reverse-cracking"].unit.ingredients = utils.t4_sp_castra
data.raw["technology"]["reverse-cracking"].unit.count = utils.t4_spcost_bigtech

data.raw["technology"]["military-transport-belt"].unit.ingredients = utils.t4_sp_castra
data.raw["technology"]["military-transport-belt"].unit.count = utils.t4_spcost_bigtech