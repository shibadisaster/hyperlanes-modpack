local utils = require("__hyperlanes-modpack__/utils")
local item_tints = require("__base__.prototypes.item-tints")
local item_sounds = require("__base__.prototypes.item_sounds")


-- Make lithium brine barrelable
data.raw["fluid"]["lithium-brine"].auto_barrel = true


-- Inert radioactive catalyst
local elcatalyst_recipe = {
    type = "recipe",
    name = "hyperlanes-elementary-catalyst",
    enabled = false,
    ingredients =
    {
        {type = "item", name = "alumina-crushed", amount = 20, quality_min = utils.quality_set[2]},
        {type = "item", name = "uranium-235", amount = 5},
        {type = "item", name = "plutonium-238", amount = 1},
        {type = "fluid", name = "ammonia", amount = 10},
    },
    energy_required = 10.0,
    results = {
        {type = "item", name = "hyperlanes-elementary-catalyst", amount = 10}
    },
    allow_productivity = true,
    categories = {"fulgoran-cryogenics"},
    auto_recycle = true
}
data:extend({elcatalyst_recipe})


-- Activated radioactive catalyst
local acelcatalyst_recipe = {
    type = "recipe",
    name = "hyperlanes-activated-elementary-catalyst",
    enabled = false,
    ingredients =
    {
        {type = "item", name = "hyperlanes-elementary-catalyst", amount = 1},
    },
    energy_required = 1.0,
    results = {
        {type = "item", name = "hyperlanes-activated-elementary-catalyst", amount = 1, ignored_by_productivity = 1, affected_by_quality = false}
    },
    allow_productivity = false,
    categories = {"electromagnetics"},
    auto_recycle = true
}
data:extend({acelcatalyst_recipe})


local ammicrosuspension_recipe = {
    type = "recipe",
    name = "hyperlanes-advanced-material-microsuspension",
    enabled = false,
    ingredients =
    {
        {type = "item", name = "tungsten-plate", amount = 10},
        {type = "item", name = "holmium-plate", amount = 10},
        {type = "item", name = "carbon-fiber", amount = 10},
        {type = "item", name = "silicon", amount = 20, quality_min = utils.quality_set[2]},
        {type = "fluid", name = "water", amount = 100},
    },
    energy_required = 20.0,
    results = {
        {type = "fluid", name = "hyperlanes-advanced-material-microsuspension", amount = 20}
    },
    allow_productivity = true,
    categories = {"fulgoran-cryogenics"},
    auto_recycle = true
}
data:extend({ammicrosuspension_recipe})


-- Tech for unlocking Advanced material microsuspension
local amms = {
    type = "technology",
    name = "hyperlanes-advanced-material-microsuspension",
    icon_size = 256,
    icon = "__hyperlanes-modpack__/graphics/technology/advanced-material-microsuspension.png",
    effects = {
        {
            type = "unlock-recipe",
            recipe = "hyperlanes-advanced-material-microsuspension"
        },
    },
    unit =
    {
        count = utils.t4_spcost_tech,
        ingredients = utils.t4_sp_cerys_radiation,
        time = 60
    },
    prerequisites = {"hyperlanes-radiation-science-pack"},
    order = "c-a",
    essential = false
}
data:extend({amms})


-- Tech for unlocking Radioactive catalyst
local elca = {
    type = "technology",
    name = "hyperlanes-elementary-catalyst",
    icon_size = 256,
    icon = "__hyperlanes-modpack__/graphics/technology/elementary-catalyst.png",
    effects = {
        {
            type = "unlock-recipe",
            recipe = "hyperlanes-elementary-catalyst"
        },
        {
            type = "unlock-recipe",
            recipe = "hyperlanes-activated-elementary-catalyst"
        },
    },
    unit =
    {
        count = utils.t4_spcost_tech,
        ingredients = utils.t4_sp_cerys_radiation,
        time = 60
    },
    prerequisites = {"hyperlanes-radiation-science-pack"},
    order = "c-a",
    essential = false
}
data:extend({elca})


-- Usable Cerys science pack
local usable_cerys_scipack = {
    type = "item",
    name = "hyperlanes-radiation-science-pack",
    icon = "__hyperlanes-modpack__/graphics/icons/radioactive-science-pack.png",
    icon_size = 64,
    color_hint = { text = "R" },
    weight = 1 * kg,
    subgroup = "science-pack",
    order = "a[automation-science-pack]-b[cerysian-science-pack]",
    default_import_location = "cerys",
    inventory_move_sound = item_sounds.science_inventory_move,
    pick_sound = item_sounds.science_inventory_pickup,
    drop_sound = item_sounds.science_inventory_move,
    stack_size = 200,
    random_tint_color = item_tints.bluish_science
}
data:extend({usable_cerys_scipack})


-- Radiation science pack recipe
local radsci_recipe = {
    type = "recipe",
    name = "hyperlanes-radiation-science-pack",
    enabled = false,
    ingredients =
    {
        {type = "item", name = "cerysian-science-pack", amount = 1},
        {type = "item", name = "uranium-235", amount = 5},
        {type = "fluid", name = "mixed-oxide-waste-solution", amount = 5},
    },
    energy_required = 5.0,
    results = {
        {type = "item", name = "hyperlanes-radiation-science-pack", amount = 2},
    },
    main_product = "hyperlanes-radiation-science-pack",
    allow_productivity = true,
    categories = {"fulgoran-cryogenics"},
    surface_conditions = {
        {
            property = "cerys-ambient-radiation",
            min = 400.0
        }
    },
    auto_recycle = false
}
data:extend({radsci_recipe})


local radsci_tech = {
    type = "technology",
    name = "hyperlanes-radiation-science-pack",
    icon_size = 256,
    icon = "__hyperlanes-modpack__/graphics/technology/radioactive-science-pack.png",
    effects = {
        {
            type = "unlock-recipe",
            recipe = "hyperlanes-radiation-science-pack"
        }
    },
    research_trigger = {
        type = "craft-fluid",
        fluid = "mixed-oxide-waste-solution"
    },
    prerequisites = {"planetslib-cerys-cargo-drops"},
    order = "c-a",
    essential = true
}
data:extend({radsci_tech})