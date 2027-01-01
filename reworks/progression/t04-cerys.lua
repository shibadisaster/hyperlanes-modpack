local utils = require("__hyperlanes-modpack__/utils")


data.raw["technology"]["planetslib-cerys-cargo-drops"].essential = true


-- Remove Lithium from Cerys, replacing it with Lithium brine
data.raw["recipe"]["cerys-lubricant-synthesis"].ingredients = {
    {type = "fluid", name = "lithium-brine", amount = 50},
    {type = "fluid", name = "light-oil", amount = 50},
}

data.raw["recipe"]["cerys-neutron-bomb"].ingredients = {
    {type = "item", name = "plutonium-239", amount = 5},
    {type = "item", name = "artillery-shell", amount = 1},
    {type = "fluid", name = "lithium-brine", amount = 50},
}
data.raw["recipe"]["cerys-neutron-bomb"].categories = {"crafting-with-fluid"}

data.raw["recipe"]["cerys-mixed-oxide-reactor"].ingredients = {
    {type = "item", name = "advanced-circuit", amount = 500},
    {type = "item", name = "electric-engine-unit", amount = 20},
    {type = "fluid", name = "lithium-brine", amount = 2500},
    {type = "item", name = "refined-concrete", amount = 500},
}
data.raw["recipe"]["cerys-mixed-oxide-reactor"].categories = {"crafting-with-fluid"}

table.remove(data.raw["technology"]["cerys-mixed-oxide-reactors"].effects, 2)
table.remove(data.raw["technology"]["cerys-fulgoran-cryogenics"].effects, 6)


-- Radioactive module
data.raw["recipe"]["cerys-radioactive-module-charged"].ingredients = {
    {type = "item", name = "uranium-235", amount = 4},
    {type = "item", name = "biter-egg", amount = 4, quality_min = utils.quality_set[2]},
    {type = "item", name = "productivity-module-3", amount = 2},
    {type = "fluid", name = "nitric-acid", amount = 25},
}
data.raw["technology"]["cerys-radioactive-module"].prerequisites = {"cerys-overclock-module"}


-- Overclock module
data.raw["recipe"]["cerys-overclock-module"].ingredients = {
    {type = "item", name = "plutonium-239", amount = 4},
    {type = "item", name = "tungsten-carbide", amount = 4, quality_min = utils.quality_set[2]},
    {type = "item", name = "speed-module-3", amount = 2},
    {type = "fluid", name = "nitric-acid", amount = 25},
}
data.raw["technology"]["cerys-overclock-module"].prerequisites = {"planetslib-cerys-cargo-drops"}


-- Radiative heater (post-Aquilo)
data.raw["recipe"]["cerys-radiative-heater"].ingredients = {
    {type = "item", name = "plutonium-238", amount = 4, quality_min = utils.quality_set[2]},
    {type = "item", name = "steel-plate", amount = 20, quality_min = utils.quality_set[4]},
    {type = "item", name = "quantum-processor", amount = 10},
    {type = "item", name = "refined-concrete", amount = 20, quality_min = utils.quality_set[4]},
    {type = "item", name = "muluna-vacuum-heating-tower", amount = 1},
}


-- Radiation-proof inserter
data.raw["recipe"]["cerys-radiation-proof-inserter"].ingredients = {
    {type = "item", name = "uranium-238", amount = 1, quality_min = utils.quality_set[2]},
    {type = "item", name = "inserter", amount = 1},
}


-- Mixed-oxide reactor
data.raw["recipe"]["mixed-oxide-reactor-equipment"].ingredients = {
    {type = "item", name = "fission-reactor-equipment", amount = 1},
    {type = "item", name = "processing-unit", amount = 200},
    {type = "item", name = "low-density-structure", amount = 50},
    {type = "item", name = "plutonium-238", amount = 10},
    {type = "item", name = "plutonium-239", amount = 10},
}


-- Labs accept new scipack!
table.insert(
    data.raw["lab"]["lab"].inputs,
    "hyperlanes-radiation-science-pack"
)

table.insert(
    data.raw["lab"]["biolab"].inputs,
    "hyperlanes-radiation-science-pack"
)

table.insert(
    data.raw["lab"]["cryolab"].inputs,
    "hyperlanes-radiation-science-pack"
)


-- ╒══════════╗ ╒═════════╗ ╒═════════╗ ╒════╗╒════╗ ╒═════════╗
-- │ ╓─┐  ╓─┐ ║ └┐  ╓───┐ ║ │  ╓────┐ ║ └┐  ╓╜└┐  ╓╜ │  ╓────┐ ║
-- └─╜ │  ║ └─╜  │  ║   └─╜ │  ║    └─╜  │  ║  │  ║  │  ║    └─╜
--     │  ║      │  ╚══╗    │  ║         │  ╚══╛  ║  │  ╚══════╗
--     │  ║      │  ╓──╜    │  ║         │  ╓──┐  ║  └──────┐  ║
--     │  ║      │  ║   ╒═╗ │  ║    ╒═╗  │  ║  │  ║  ╒═╗    │  ║
--    ╒╛  ╚╗    ╒╛  ╚═══╛ ║ │  ╚════╛ ║ ╒╛  ╚╗╒╛  ╚╗ │ ╚════╛  ║
--    └────╜    └─────────╜ └─────────╜ └────╜└────╜ └─────────╜

data.raw["technology"]["moon-discovery-cerys"].unit.ingredients = utils.t4_sp
data.raw["technology"]["moon-discovery-cerys"].unit.count = utils.t4_spcost_planet

data.raw["technology"]["planetslib-cerys-cargo-drops"].essential = false

data.raw["technology"]["cerys-overclock-module"].prerequisites = {"hyperlanes-radiation-science-pack"}
data.raw["technology"]["cerys-overclock-module"].unit.ingredients = utils.t4_sp_cerys_radiation
data.raw["technology"]["cerys-overclock-module"].unit.count = utils.t4_spcost_bigtech

data.raw["technology"]["cerys-radioactive-module"].unit.ingredients = utils.t4_sp_cerys_radiation
data.raw["technology"]["cerys-radioactive-module"].unit.count = utils.t4_spcost_bigtech