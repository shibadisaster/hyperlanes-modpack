local utils = require("__hyperlanes-modpack__/utils")


-- Since this requires 4 planetary science packs, exploration science requires vulc, fulg, gleba, AND cerys to obtain, cerys only being doable after the rest are complete because of EPP gating
-- local exsp_tech = data.raw["technology"]["interstellar-science-pack"]
-- table.insert(exsp_tech.prerequisites, "cerysian-science-pack")

-- Nanofoamed polymers: tech moved to require Cerysian science pack 
local nanopoly_tech = data.raw["technology"]["muluna-nanofoamed-polymers"]
table.insert(nanopoly_tech.prerequisites, "battlefield-science-pack")
table.insert(nanopoly_tech.prerequisites, "hyperlanes-radiation-science-pack")
table.insert(nanopoly_tech.prerequisites, "planet-crucible-science-pack")

-- Telescope: tech moved to require nanofoamed polymers
local telesc_tech = data.raw["technology"]["muluna-telescope"]
table.insert(telesc_tech.prerequisites, "muluna-nanofoamed-polymers")


-- Low density space platform foundation
data.raw["recipe"]["low-density-space-platform-foundation"].ingredients = {
    {type = "item", name = "low-density-structure", amount = 1},
    {type = "item", name = "aluminum-plate", amount = 5, quality_min = utils.quality_set[2]},
    {type = "item", name = "steel-plate", amount = 5, quality_min = utils.quality_set[2]},
    {type = "item", name = "muluna-microcellular-plastic", amount = 5},
    {type = "item", name = "space-platform-foundation", amount = 1},
    {type = "fluid", name = "hyperlanes-advanced-material-microsuspension", amount = 5},
}
data.raw["recipe"]["low-density-space-platform-foundation"].surface_conditions = {
    {
        property = "gravity",
        min = 2,
        max = 2,
    },
    {
        property = "oxygen",
        min = 0,
        max = 0,
    }
}
data.raw["recipe"]["low-density-space-platform-foundation"].categories = {"crafting-with-fluid", "space-manufacturing"}

data.raw["technology"]["low-density-space-platform-foundation"].prerequisites = {
    "muluna-nanofoamed-polymers",
    "hyperlanes-advanced-material-microsuspension"
}


-- Rigor module 1
data.raw["technology"]["rigor-module"].prerequisites = {
    "interstellar-science-pack",
    "modules"
}
data.raw["recipe"]["rigor-module"].ingredients = {
    {type = "item", name = "advanced-circuit", amount = 5},
    {type = "item", name = "processing-unit", amount = 5},
    {type = "item", name = "uranium-235", amount = 1},
}


-- Space chest
table.insert(
    data.raw["recipe"]["space-chest-muluna"].ingredients,
    {type = "item", name = "steel-chest", amount = 1, quality_min = utils.quality_set[2]}
)


-- Crusher 2
data.raw["recipe"]["crusher-2"].ingredients = {
    {type = "item", name = "aluminum-plate", amount = 10, quality_min = utils.quality_set[2]},
    {type = "item", name = "uranium-238", amount = 2},
    {type = "item", name = "tungsten-plate", amount = 10},
    {type = "item", name = "crusher", amount = 1},
    {type = "item", name = "speed-module-3", amount = 1},
}
table.insert(data.raw["recipe"]["crusher-2"].categories, "space-manufacturing")


-- LDSPF
table.insert(data.raw["recipe"]["low-density-space-platform-foundation"].categories, "space-manufacturing")


-- Cycling steam turbine
data.raw["recipe"]["muluna-cycling-steam-turbine"].ingredients = {
    {type = "item", name = "aluminum-plate", amount = 10, quality_min = utils.quality_set[2]},
    {type = "item", name = "tungsten-plate", amount = 10},
    {type = "item", name = "superconductor", amount = 10},
    {type = "item", name = "pipe", amount = 20},
    {type = "item", name = "steam-turbine", amount = 1},
    {type = "item", name = "quality-module", amount = 1},
}


-- Satellite radar
data.raw["recipe"]["muluna-satellite-radar"].ingredients = {
    {type = "item", name = "processing-unit", amount = 500},
    {type = "item", name = "aluminum-plate", amount = 500, quality_min = utils.quality_set[2]},
    {type = "item", name = "superconductor", amount = 500},
    {type = "item", name = "silicon-cell", amount = 100},
    {type = "item", name = "muluna-telescope", amount = 50},
    {type = "item", name = "radar", amount = 250},
}


-- Space chest nerf
-- data.raw["container"]["space-chest-muluna"].inventory_size = 3


-- ╒══════════╗ ╒═════════╗ ╒═════════╗ ╒════╗╒════╗ ╒═════════╗
-- │ ╓─┐  ╓─┐ ║ └┐  ╓───┐ ║ │  ╓────┐ ║ └┐  ╓╜└┐  ╓╜ │  ╓────┐ ║
-- └─╜ │  ║ └─╜  │  ║   └─╜ │  ║    └─╜  │  ║  │  ║  │  ║    └─╜
--     │  ║      │  ╚══╗    │  ║         │  ╚══╛  ║  │  ╚══════╗
--     │  ║      │  ╓──╜    │  ║         │  ╓──┐  ║  └──────┐  ║
--     │  ║      │  ║   ╒═╗ │  ║    ╒═╗  │  ║  │  ║  ╒═╗    │  ║
--    ╒╛  ╚╗    ╒╛  ╚═══╛ ║ │  ╚════╛ ║ ╒╛  ╚╗╒╛  ╚╗ │ ╚════╛  ║
--    └────╜    └─────────╜ └─────────╜ └────╜└────╜ └─────────╜

data.raw["technology"]["muluna-telescope"].unit.ingredients = utils.t4_sp_premuluna
data.raw["technology"]["muluna-telescope"].unit.count = utils.t4_spcost_tech

data.raw["technology"]["crusher-2"].unit.ingredients = utils.t5_sp
data.raw["technology"]["crusher-2"].unit.count = utils.t4_spcost_bigtech

data.raw["technology"]["muluna-asteroid-upcycling"].unit.ingredients = utils.t5_sp
data.raw["technology"]["muluna-asteroid-upcycling"].unit.count = utils.t4_spcost_bigtech

data.raw["technology"]["advanced-space-science-pack"].unit.ingredients = utils.t5_sp
data.raw["technology"]["advanced-space-science-pack"].unit.count = utils.t4_spcost_tech

data.raw["technology"]["muluna-cycling-steam-turbine"].prerequisites = {
    "interstellar-science-pack"
}
data.raw["technology"]["muluna-cycling-steam-turbine"].unit.ingredients = utils.t5_sp
data.raw["technology"]["muluna-cycling-steam-turbine"].unit.count = utils.t4_spcost_bigtech

data.raw["technology"]["water-recycling-productivity"].unit.ingredients = utils.t5_sp
data.raw["technology"]["water-recycling-productivity"].unit.count_formula = "1.5^(L-1)*" .. utils.t4_spcost_tech

data.raw["technology"]["thruster-fuel-productivity"].unit.ingredients = utils.t5_sp
data.raw["technology"]["thruster-fuel-productivity"].unit.count_formula = "1.5^(L-1)*" .. utils.t4_spcost_bigtech

data.raw["technology"]["muluna-satellite-radar"].unit.ingredients = utils.t5_sp
data.raw["technology"]["muluna-satellite-radar"].unit.count = utils.t4_spcost_bigtech

data.raw["technology"]["muluna-vacuum-heating-tower"].unit.ingredients = utils.t5_sp
data.raw["technology"]["muluna-vacuum-heating-tower"].unit.count = utils.t4_spcost_tech

data.raw["technology"]["rigor-module-3"].unit.ingredients = utils.placeholder_sp

data.raw["technology"]["space-chest-muluna"].unit.ingredients = utils.t5_sp
data.raw["technology"]["space-chest-muluna"].unit.count = utils.t4_spcost_tech

data.raw["technology"]["rigor-module"].unit.ingredients = utils.t5_sp
data.raw["technology"]["rigor-module"].unit.count = utils.t4_spcost_bigtech

for index, asteroid_name in ipairs(utils.upcyclable_asteroids) do
    table.insert(data.raw["technology"]["muluna-asteroid-upcycling"].effects, {
        type = "unlock-recipe",
        recipe = asteroid_name .. "-upcycling-q0-to-q1"
    })
    table.insert(data.raw["technology"]["muluna-asteroid-upcycling"].effects, {
        type = "unlock-recipe",
        recipe = asteroid_name .. "-upcycling-q1-to-q2"
    })
end

data.raw["technology"]["muluna-asteroid-upcycling"].icon = nil
data.raw["technology"]["muluna-asteroid-upcycling"].icons = {
    {
        icon = "__hyperlanes-modpack__/graphics/technology/upcycling-base.png",
        icon_size = 256,
        scale = 1.0
    },
    {
        icon = "__space-age__/graphics/icons/metallic-asteroid-chunk.png",
        icon_size = 64,
        scale = 1.0
    },
    {
        icon = "__hyperlanes-modpack__/graphics/icons/q2.png",
        icon_size = 64,
        scale = 0.5
    },
    {
        icon = "__muluna-graphics__/graphics/icons/raw-astronomical-data.png",
        icon_size = 64,
        scale = 2.00 / math.sqrt(1.0),
        shift = {43.84 * 1.50, -43.84 * 1.50},
        floating = true
    },
}


-- Make all fuels/oxys unbarrelable UNTIL their research is unlocked
local new_effects = {}
for i, effect in ipairs(data.raw["technology"]["fluid-handling"].effects) do
    if effect.type == "unlock-recipe" then
        local carried_over = true

        if string.find(effect.recipe, "thruster-fuel", 1, true) then carried_over = false end
        if string.find(effect.recipe, "thruster-oxidizer", 1, true) then carried_over = false end
        if string.find(effect.recipe, "plasmafuel", 1, true) then carried_over = false end
        if string.find(effect.recipe, "fluorofuel", 1, true) then carried_over = false end

        if carried_over then
            table.insert(new_effects, effect)
        end
    end
end
data.raw["technology"]["fluid-handling"].effects = new_effects

data.raw["recipe"]["thruster-fuel-barrel"].enabled = false
data.raw["recipe"]["thruster-oxidizer-barrel"].enabled = false
data.raw["recipe"]["planet-crucible-thruster-fuel-barrel"].enabled = false
data.raw["recipe"]["planet-crucible-thruster-oxidizer-barrel"].enabled = false
data.raw["recipe"]["fluorofuel-barrel"].enabled = false
data.raw["recipe"]["plasmafuel-barrel"].enabled = false

data.raw["recipe"]["empty-thruster-fuel-barrel"].enabled = false
data.raw["recipe"]["empty-thruster-oxidizer-barrel"].enabled = false
data.raw["recipe"]["empty-planet-crucible-thruster-fuel-barrel"].enabled = false
data.raw["recipe"]["empty-planet-crucible-thruster-oxidizer-barrel"].enabled = false
data.raw["recipe"]["empty-fluorofuel-barrel"].enabled = false
data.raw["recipe"]["empty-plasmafuel-barrel"].enabled = false





-- ╒═════════╗ ╒═════════╗  ╒════════════╗  ╒═════════╗  ╒═════════╗ ╒═════════╗
-- │  ╓────┐ ║ │  ╓───┐  ║  │  ╓─┐  ╓─┐  ║  └┐  ╓───┐ ╚╗ │  ╓───┐  ║ │  ╓────┐ ║
-- │  ║    └─╜ │  ║   │  ║  │  ║ │  ║ │  ║   │  ║   │  ║ │  ║   │  ║ │  ║    └─╜
-- │  ║        │  ║   │  ║  │  ║ │  ║ │  ║   │  ╚═══╛  ║ │  ║   │  ║ │  ╚══════╗
-- │  ║        │  ║   │  ║  │  ║ │  ║ │  ║   │  ╓───┐  ║ │  ║   │  ║ └──────┐  ║
-- │  ║    ╒═╗ │  ║   │  ║  │  ║ └──╜ │  ║   │  ║   │  ║ │  ║   │  ║ ╒═╗    │  ║
-- │  ╚════╛ ║ │  ╚═══╛  ║ ╒╛  ╚╗    ╒╛  ╚╗ ╒╛  ╚═══╛ ╓╜ │  ╚═══╛  ║ │ ╚════╛  ║
-- └─────────╜ └─────────╜ └────╜    └────╜ └─────────╜  └─────────╜ └─────────╜

-- Castra + Cerys = lithium-battery
data.raw["technology"]["lithium-battery"].prerequisites = {"battlefield-science-pack", "hyperlanes-radiation-science-pack"}
data.raw["technology"]["lithium-battery"].unit.ingredients = utils.t4_sp_castra_cerys
data.raw["technology"]["lithium-battery"].unit.count = utils.t4_spcost_bigtech

data.raw["technology"]["energy-shield-mk3-equipment"].prerequisites = {"lithium-battery", "energy-shield-mk2-equipment"}
data.raw["technology"]["energy-shield-mk3-equipment"].unit.ingredients = utils.t4_sp_castra_cerys
data.raw["technology"]["energy-shield-mk3-equipment"].unit.count = utils.t4_spcost_bigtech

data.raw["technology"]["battery-mk3-equipment"].prerequisites = {"lithium-battery", "battery-mk2-equipment"}
data.raw["technology"]["battery-mk3-equipment"].unit.ingredients = utils.t4_sp_castra_cerys
data.raw["technology"]["battery-mk3-equipment"].unit.count = utils.t4_spcost_bigtech

data.raw["technology"]["jammed-data-collector"].unit.ingredients = utils.t4_sp_castra_cerys
data.raw["technology"]["jammed-data-collector"].unit.count = utils.t4_spcost_bigtech


-- Castra + Crucible = planet-crucible-military
data.raw["technology"]["planet-crucible-military"].prerequisites = {"battlefield-science-pack", "planet-crucible-science-pack"}
data.raw["technology"]["planet-crucible-military"].unit.ingredients = utils.t4_sp_castra_crucible
data.raw["technology"]["planet-crucible-military"].unit.count = utils.t4_spcost_bigtech

data.raw["technology"]["planet-crucible-military-2"].unit.ingredients = utils.t4_sp_castra_crucible
data.raw["technology"]["planet-crucible-military-2"].unit.count = utils.t4_spcost_bigtech


-- Cerys + Crucible = planet-crucible-lithium-hydride
data.raw["technology"]["planet-crucible-lithium-hydride"].prerequisites = {"hyperlanes-radiation-science-pack", "planet-crucible-science-pack"}
data.raw["technology"]["planet-crucible-lithium-hydride"].unit.ingredients = utils.t4_sp_cerys_crucible
data.raw["technology"]["planet-crucible-lithium-hydride"].unit.count = utils.t4_spcost_bigtech