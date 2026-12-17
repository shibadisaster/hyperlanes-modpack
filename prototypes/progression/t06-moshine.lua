local utils = require("__hyperlanes-modpack__/utils")
local item_tints = require("__base__.prototypes.item-tints")
local item_sounds = require("__base__.prototypes.item_sounds")


-- Sand unification
local sand_recipe = {
    type = "recipe",
    name = "hyperlanes-sand-to-planetaris-sand",
    enabled = false,
    ingredients =
    {
        {type = "item", name = "sand", amount = 200},
    },
    energy_required = 2.0,
    results = {
        {type = "fluid", name = "planetaris-sand", amount = 50}
    },
    allow_productivity = true,
    categories = {"sifting"}
}
data:extend({sand_recipe})


-- ╒══════════╗  ╒════════╗  ╒══════════╗ ╒══════════╗      ╒═════════╗
-- └┐  ╓───┐  ║  │  ╓──┐  ║  └┐  ╓───┐  ║ │ ╓─┐  ╓─┐ ║      │ ╓────┐  ║
--  │  ║   │  ║  │  ║  │  ║   │  ║   │  ║ └─╜ │  ║ └─╜      └─╜  ╒═╛ ╓╜
--  │  ╚═══╛  ║  │  ╚══╛  ║   │  ╚═══╛  ║     │  ║             ╒═╛ ╓─╜ 
--  │  ╓──────╜  │  ╓──┐  ║   │  ╓┐  ╓──╜     │  ║           ╒═╛ ╓─╜   
--  │  ║         │  ║  │  ║   │  ║└┐ ╚╗       │  ║          ╒╛ ╓─╜     
-- ╒╛  ╚╗       ╒╛  ╚╗╒╛  ╚╗ ╒╛  ╚╗└┐ ╚═╗    ╒╛  ╚╗         │  ╚══════╗
-- └────╜       └────╜└────╜ └────╜ └───╜    └────╜         └─────────╜

local primed_tier_8 = table.deepcopy(data.raw["module"]["ai-tier-8"])
primed_tier_8.name = "hyperlanes-ai-tier-8-primed"
primed_tier_8.effect = {
    speed = 10.24 / 2.0
}
primed_tier_8.icon = "__hyperlanes-modpack__/graphics/icons/tier-8-primed.png"
primed_tier_8.icons = nil
data:extend({primed_tier_8})

local primed_tier_9 = table.deepcopy(data.raw["module"]["ai-tier-9"])
primed_tier_9.name = "hyperlanes-ai-tier-9-primed"
primed_tier_9.effect = {
    speed = 14.58 / 2.0
}
primed_tier_9.icon = "__hyperlanes-modpack__/graphics/icons/tier-9-primed.png"
primed_tier_9.icons = nil
data:extend({primed_tier_9})

-- Primed tier 8
local prt8_recipe = {
    type = "recipe",
    name = "hyperlanes-ai-tier-8-primed",
    enabled = false,
    ingredients =
    {
        
        {type = "item", name = "ai-tier-8", amount = 1},
        {type = "fluid", name = "cosmic-data", amount = 50},
    },
    energy_required = 3.0,
    results = {
        {type = "item", name = "hyperlanes-ai-tier-8-primed", amount = 1}
    },
    allow_productivity = true,
    categories = {"data-processing"}
}
data:extend({prt8_recipe})


-- Primed tier 9
local prt9_recipe = {
    type = "recipe",
    name = "hyperlanes-ai-tier-9-primed",
    enabled = false,
    ingredients =
    {
        
        {type = "item", name = "ai-tier-9", amount = 1},
        {type = "item", name = "hyperlanes-volatile-catalyst", amount = 1},
        {type = "fluid", name = "cosmic-data", amount = 100},
    },
    energy_required = 3.0,
    results = {
        {type = "item", name = "hyperlanes-ai-tier-9-primed", amount = 1},
        {type = "item", name = "hyperlanes-volatile-catalyst", amount = 1, ignored_by_productivity = 1, independent_probability = 0.98, affected_by_quality = false},
    },
    main_product = "hyperlanes-ai-tier-9-primed",
    allow_productivity = true,
    categories = {"data-processing"}
}
data:extend({prt9_recipe})


-- Usable Moshine science pack
local usable_moshine_scipack = {
    type = "item",
    name = "hyperlanes-computation-science-pack",
    icon = "__hyperlanes-modpack__/graphics/icons/computation-science-pack.png",
    icon_size = 64,
    color_hint = { text = "R" },
    weight = 1 * kg,
    subgroup = "science-pack",
    order = "a[automation-science-pack]-b[cerysian-science-pack]",
    default_import_location = "moshine",
    inventory_move_sound = item_sounds.science_inventory_move,
    pick_sound = item_sounds.science_inventory_pickup,
    drop_sound = item_sounds.science_inventory_move,
    stack_size = 200,
    random_tint_color = item_tints.bluish_science
}
data:extend({usable_moshine_scipack})


-- Computation science pack recipe
local compsci_recipe = {
    type = "recipe",
    name = "hyperlanes-computation-science-pack",
    enabled = false,
    ingredients =
    {
        {type = "item", name = "model-unstable", amount = 1},
        {type = "item", name = "model-stable", amount = 1},
        {type = "item", name = "magnet", amount = 10},
        {type = "item", name = "glass", amount = 3},
        {type = "item", name = "ai-tier-8", amount = 1},
    },
    energy_required = 30.0,
    results = {
        {type = "item", name = "hyperlanes-computation-science-pack", amount = 10},
        {type = "item", name = "ai-tier-8", amount = 1, ignored_by_productivity = 1, affected_by_quality = false, shared_probability = {min = 0.00, max = 0.25}},
        {type = "item", name = "ai-tier-7", amount = 1, ignored_by_productivity = 1, affected_by_quality = false, shared_probability = {min = 0.25, max = 0.50}},
        {type = "item", name = "ai-tier-6", amount = 1, ignored_by_productivity = 1, affected_by_quality = false, shared_probability = {min = 0.50, max = 0.75}},
        {type = "item", name = "ai-tier-5", amount = 1, ignored_by_productivity = 1, affected_by_quality = false, shared_probability = {min = 0.75, max = 1.00}},
    },
    main_product = "hyperlanes-computation-science-pack",
    allow_productivity = true,
    categories = {"advanced-crafting"},
    surface_conditions = {
        {
            property = "pressure",
            min = 701.0,
            max = 701.0
        }
    },
    auto_recycle = false
}
data:extend({compsci_recipe})


local compsci_tech = {
    type = "technology",
    name = "hyperlanes-computation-science-pack",
    icon_size = 256,
    icon = "__hyperlanes-modpack__/graphics/technology/computation-science-pack.png",
    effects = {
        {
            type = "unlock-recipe",
            recipe = "hyperlanes-computation-science-pack"
        }
    },
    research_trigger = {
        type = "craft-item",
        item = "ai-tier-8",
        count = 1
    },
    prerequisites = {"moshine-tech-ai-tier-8"},
    order = "c-a",
    essential = true
}
data:extend({compsci_tech})


-- ╒═════════╗   ╒════════╗  ╒══════════╗  ╒════════╗       ╒═════════╗ ╒═════════╗ ╒══════╗
-- └┐  ╓───┐ ╚╗  │  ╓──┐  ║  │ ╓─┐  ╓─┐ ║  │  ╓──┐  ║       │  ╓────┐ ║ │  ╓────┐ ║ └─┐  ╓─╜
--  │  ║   │  ║  │  ║  │  ║  └─╜ │  ║ └─╜  │  ║  │  ║       │  ║    └─╜ │  ║    └─╜   │  ║  
--  │  ║   │  ║  │  ╚══╛  ║      │  ║      │  ╚══╛  ║       │  ╚══════╗ │  ║          │  ║  
--  │  ║   │  ║  │  ╓──┐  ║      │  ║      │  ╓──┐  ║       └──────┐  ║ │  ║          │  ║  
--  │  ║   │  ║  │  ║  │  ║      │  ║      │  ║  │  ║       ╒═╗    │  ║ │  ║    ╒═╗   │  ║  
-- ╒╛  ╚═══╛ ╓╜ ╒╛  ╚╗╒╛  ╚╗    ╒╛  ╚╗    ╒╛  ╚╗╒╛  ╚╗      │ ╚════╛  ║ │  ╚════╛ ║ ╒═╛  ╚═╗
-- └─────────╜  └────╜└────╜    └────╜    └────╜└────╜      └─────────╜ └─────────╜ └──────╜
local data_analysis_tech = {
    type = "technology",
    name = "hyperlanes-data-analysis",
    -- icon_size = 256,
    -- icon = "__hyperlanes-modpack__/graphics/icons/tech-placeholder.png",
    icons = {
        {
            icon = "__hyperlanes-modpack__/graphics/technology/data-analysis-unlock-base.png",
            icon_size = 256
        },
        {
            icon = data.raw["item"]["automation-science-pack"].icon,
            icon_size = 64,
            scale = 1.0
        },
        {
            icon = "__hyperlanes-modpack__/graphics/icons/q3.png",
            icon_size = 64,
            scale = 0.25,
            shift = {0, 8}
        },
    },
    effects = {},
    unit =
    {
        count = utils.t6_spcost_bigtech * 2,
        ingredients = utils.t6_sp_moshine,
        time = 30
    },
    prerequisites = {"hyperlanes-computation-science-pack"},
    order = "c-a",
    essential = false
}
data:extend({data_analysis_tech})





local item_sounds = require("__base__.prototypes.item_sounds")


for index, science_name in ipairs(utils.data_analysis_sciences) do
    local science_color = utils.science_colors_hex[science_name .. "-science-pack"]


    local data_fluid = {
        type = "fluid",
        name = "hyperlanes-" .. science_name .. "-data",
        localised_name = "[font=moshine-data][color=#" .. utils.science_colors_hex[science_name .. "-science-pack"] .. "]" .. utils.science_data_names[science_name .. "-science-pack"] .. ".data" .. "[/color][/font]",
        subgroup = "data-fluid",
        order = utils.science_order[science_name .. "-science-pack"],
        default_temperature = 15,
        gas_temperature = 0,
        base_color = utils.science_colors[science_name .. "-science-pack"],
        flow_color = utils.science_colors[science_name .. "-science-pack"],
        icon = "__hyperlanes-modpack__/graphics/icons/data/" .. science_name .. ".png",
        auto_barrel = false,
        draw_as_glow = true,
    }
    local data_recipe = {
        type = "recipe",
        name = "hyperlanes-" .. science_name .. "-data",
        enabled = false,
        ingredients =
        {
            {type = "item", name = science_name .. "-science-pack", amount = 10, quality_min = "rare"},
            {type = "fluid", name = "raw-data", amount = 10},
        },
        energy_required = 10.0,
        results = {
            {type = "fluid", name = "hyperlanes-" .. science_name .. "-data", amount_min = 0, amount_max = 20},
        },
        allow_productivity = true,
        categories = {"data-processing"}
    }
    local datacell = {
        type = "item",
        name = "hyperlanes-datacell-" .. science_name,
        -- icon = "__Moshine__/graphics/icons/data/datacell-cosmic-data.png",
        localised_name = "Datacell with [font=moshine-data][color=#" .. utils.science_colors_hex[science_name .. "-science-pack"] .. "]" .. utils.science_data_names[science_name .. "-science-pack"] .. ".data" .. "[/color][/font]",
        icons = {
            {
                icon = "__Moshine__/graphics/icons/data/datacell-empty.png"
            },
            {
                icon = "__hyperlanes-modpack__/graphics/icons/data/" .. science_name .. ".png",
                scale = 0.275,
                shift = {0, -2.5}
            },
        },
        subgroup = "moshine-datacells",
        order = utils.science_order[science_name .. "-science-pack"],
        inventory_move_sound = item_sounds.module_inventory_move,
        pick_sound = item_sounds.module_inventory_pickup,
        drop_sound = item_sounds.module_inventory_move,
        default_import_location = "moshine",
        --durability = 1,
        --durability_description_key = "description.science-pack-remaining-amount-key",
        --factoriopedia_durability_description_key = "description.factoriopedia-science-pack-remaining-amount-key",
        --durability_description_value = "description.science-pack-remaining-amount-value",
        stack_size = 200,
        weight = 0.5*kg,
        plant_result = "hyperlanes-analyze-data-" .. science_name
    }
    local datacell_recipe = {
        type = "recipe",
        name = "hyperlanes-datacell-" .. science_name,
        -- icon = "__Moshine__/graphics/icons/data/datacell-cosmic-data.png",
        localised_name = "Datacell: [font=moshine-data][color=#" .. utils.science_colors_hex[science_name .. "-science-pack"] .. "]" .. utils.science_data_names[science_name .. "-science-pack"] .. ".data" .. "[/color][/font] loading",
        categories = {"data-processing"},
        subgroup = "moshine-datacells",
        order = utils.science_order[science_name .. "-science-pack"],
        hide_from_player_crafting = true,
        energy_required = 1.0,
        ingredients = {
            {type = "item", name = "datacell-empty", amount = 1, ignored_by_stats = 1},
            {type = "fluid", name = "hyperlanes-" .. science_name .. "-data", amount = 100, ignored_by_stats = 100},
        },
        results = {{type = "item", name = "hyperlanes-datacell-" .. science_name, amount = 1, ignored_by_stats = 1}},
        allow_productivity = false,
        auto_recycle = false,
        enabled = false,
        crafting_machine_tint = {primary = {255, 63, 63}},
    }
    local emptying_datacell_recipe = {
        type = "recipe",
        name = "hyperlanes-datacell-remove-" .. science_name,
        -- icon = "__Moshine__/graphics/icons/data/datacell-cosmic-data-remove.png",
        localised_name = "Datacell: [font=moshine-data][color=#" .. utils.science_colors_hex[science_name .. "-science-pack"] .. "]" .. utils.science_data_names[science_name .. "-science-pack"] .. ".data" .. "[/color][/font] unloading",
        icons = {
            {
                icon = "__hyperlanes-modpack__/graphics/icons/empty.png",
            },
            {
                icon = "__Moshine__/graphics/icons/data/datacell-empty.png",
                scale = 0.35,
                shift = {-4, -4},
                floating = true
            },
            {
                icon = "__hyperlanes-modpack__/graphics/icons/data/" .. science_name .. ".png",
                scale = 0.42,
                shift = {4, 4},
                floating = true,
            },
        },
        categories = {"data-processing"},
        subgroup = "moshine-datacells",
        order = utils.science_order[science_name .. "-science-pack"],
        hide_from_player_crafting = true,
        hide_from_stats = true,
        energy_required = 1.0,
        ingredients = {
            {type = "item", name = "hyperlanes-datacell-" .. science_name, amount = 1, ignored_by_stats = 1},
        },
        results = {
            {type = "item", name = "datacell-empty", amount = 1, ignored_by_stats = 1},
            {type = "fluid", name = "hyperlanes-" .. science_name .. "-data", amount = 100, ignored_by_stats = 100},
        },
        allow_productivity = false,
        auto_recycle = false,
        enabled = false,
        crafting_machine_tint = {primary = {255, 63, 63}},
    }
    local data_unlock_tech = {
        type = "technology",
        name = "hyperlanes-" .. science_name .. "-data-unlock",
        localised_name = utils.science_names[science_name .. "-science-pack"] .. " data collection",
        -- icon_size = 256,
        -- icon = "__hyperlanes-modpack__/graphics/icons/tech-placeholder.png",
        icons = {
            {
                icon = "__hyperlanes-modpack__/graphics/technology/data-analysis-base.png",
                icon_size = 256,
                tint = utils.science_colors[science_name .. "-science-pack"]
            },
            {
                icon = "__hyperlanes-modpack__/graphics/icons/data/" .. science_name .. ".png",
                icon_size = 64,
                scale = 1.0
            },
        },
        effects = {
            {
                type = "unlock-recipe",
                recipe = "hyperlanes-" .. science_name .. "-data"
            },
            {
                type = "unlock-recipe",
                recipe = "hyperlanes-datacell-" .. science_name
            },
            {
                type = "unlock-recipe",
                recipe = "hyperlanes-datacell-remove-" .. science_name
            },
            {
                type = "unlock-recipe",
                recipe = "hyperlanes-datacell-" .. science_name .. "-analyzed"
            },
            {
                type = "unlock-recipe",
                recipe = "hyperlanes-datacell-remove-" .. science_name .. "-analyzed"
            },
        },
        research_trigger = {
            type = "craft-item",
            item = {name = science_name .. "-science-pack", quality = "rare", comparator = ">="},
            count = 200
        },
        prerequisites = {"hyperlanes-data-analysis", utils.data_analysis_sciences_technology_associations[science_name]},
        order = "zzz-data-analysis-" .. utils.science_order[science_name .. "-science-pack"],
        essential = false
    }
    local data_infinite_tech = {
        type = "technology",
        name = "hyperlanes-" .. science_name .. "-data-infinite",
        localised_name = utils.science_names[science_name .. "-science-pack"] .. " data analysis",
        -- icon_size = 256,
        -- icon = "__hyperlanes-modpack__/graphics/icons/tech-placeholder.png",
        icons = {
            {
                icon = "__hyperlanes-modpack__/graphics/technology/data-analysis-base.png",
                icon_size = 256,
                tint = utils.science_colors[science_name .. "-science-pack"]
            },
            {
                icon = "__hyperlanes-modpack__/graphics/icons/data/" .. science_name .. "-analyzed.png",
                icon_size = 64,
                scale = 1.0
            },
        },
        effects = {},
        max_level = "infinite",
        unit =
        {
            count_formula = "1.25^(L-1)*30",
            ingredients = {
                {"hyperlanes-datacell-" .. science_name .. "-analyzed", 1}
            },
            time = 100000
        },
        prerequisites = {"hyperlanes-" .. science_name .. "-data-unlock"},
        order = "zzz-data-analysis-" .. utils.science_order[science_name .. "-science-pack"],
        essential = false
    }
    local analyzing_plant = {
        type = "plant",
        name = "hyperlanes-analyze-data-" .. science_name,
        localised_name = "[font=moshine-data][color=#" .. utils.science_colors_hex[science_name .. "-science-pack"] .. "]" .. utils.science_data_names[science_name .. "-science-pack"] .. ".data" .. "[/color][/font] analysis",
        icon = "__Moshine__/graphics/icons/data/processing-grid-process-equation.png",
        flags = {"placeable-neutral"},
        minable =
        {
            mining_particle = "wooden-particle",
            mining_time = 0.2,
            results = {{type = "item", name = "hyperlanes-datacell-" .. science_name .. "-analyzed", amount = 1}},
            mining_trigger =
            {
                {
                    type = "direct",
                    action_delivery =
                    {
                        {
                            type = "instant",
                            target_effects = {
                                {
                                    type = "play-sound",
                                    sound = sound_variations("__Moshine-assets__/sound/entity/agricultural-tower/cervo", 13, 0.9),
                                    damage_type_filters = "fire"
                                }
                            }
                        }
                    }
                }
            }
        },
        mining_sound = sound_variations("__Moshine-assets__/sound/entity/agricultural-tower/cervo", 13, 0.9), --sound_variations("__space-age__/sound/mining/axe-mining-yumako-tree", 5, 0.6),
        mined_sound = sound_variations("__Moshine-assets__/sound/entity/agricultural-tower/cervo", 13, 0.9), --sound_variations("__space-age__/sound/mining/mined-yumako-tree", 6, 0.3),
        growth_ticks = 300 * 60,
        --harvest_emissions = plant_harvest_emissions,
        --emissions_per_second = plant_emissions,
        max_health = 50,
        collision_box = {{-0.3, -0.3}, {0.3, 0.3}},
        --collision_mask = {layers={player=true, ground_tile=true, train=true}},
        selection_box = {{-1, -1}, {1, 1}},
        sticker_box = {{-1, -1}, {1, 1}},
        drawing_box_vertical_extension = 0.8,
        --subgroup = "moshine-processes",
        --order = "lll",
        impact_category = "tree",
        --factoriopedia_simulation = simulations.factoriopedia_yumako_tree,
        autoplace =
        {
            --control = "gleba_plants",
            --order = "a[tree]-b[forest]-a",
            --probability_expression = "min(0.2, 0.3 * (1 - gleba_plants_noise) * control:gleba_plants:size)",
            --richness_expression = "random_penalty_at(3, 1)",
            probability_expression = 0,
            tile_restriction = {"webbed_processor_tile"},
        },
        tile_buildability_rules = {
            {
                area = {{-0.5, -0.5}, {0.5, 0.5}},
                required_tiles = {layers = {ground_tile = true}},
            }
        },
        --variations = gleba_tree_variations("yumako-tree", 8, 4, 1.3),
        stateless_visualisation_variations = {
            {
                animation = {
                    sheets = {
                        {
                            variation_count = 1,
                            filenames = {"__Moshine-assets__/graphics/entity/quantum-computer/plant.png"},
                            size = 128,
                            lines_per_file = 25,
                            frame_count = 100,
                            animation_speed = 0.15,
                            scale = 0.5,
                            draw_as_glow = true,
                            frame_sequence = { 1, 2, 3, 1, 4, 5, 6, 1, 7, 8, 9, 10, 10, 11, 12, 1, 1, 13, 14, 15, 15, 13, 16, 17, 1, 18, 1, 19, 19, 20, 21, 22, 1, 22, 23, 1, 24, 25, 1, 12, 5, 6, 1, 15, 11, 7, 1, 8, 5, 4 ,
                            1, 1, 3, 1, 11, 5, 6, 1, 22, 8, 9, 1, 10, 1, 12, 1, 1, 3, 4, 1, 1, 13, 16, 17, 1, 16, 1, 1, 1, 1, 1, 22, 1, 22, 7, 1, 24, 6, 1, 1, 1, 1, 1, 1, 7, 7, 1, 11, 5, 1
                            }
                        },
                    }
                }
            }
        },
        pictures =
        {
            layers =
            {
                {
                    filename = "__core__/graphics/empty.png",
                    width = 1,
                    height = 1,
                }
            }
        },
        map_color = {200, 250, 80},
    }

    table.insert(data.raw["agricultural-tower"]["processing-grid"].accepted_seeds, "hyperlanes-datacell-" .. science_name)

    local analyzed_data_fluid = {
        type = "fluid",
        name = "hyperlanes-" .. science_name .. "-data-analyzed",
        localised_name = "[font=moshine-data][color=#" .. utils.science_colors_hex[science_name .. "-science-pack"] .. "]" .. utils.science_data_names[science_name .. "-science-pack"] .. "_analyzed.data" .. "[/color][/font]",
        subgroup = "data-fluid",
        order = utils.science_order[science_name .. "-science-pack"],
        default_temperature = 15,
        gas_temperature = 0,
        base_color = utils.science_colors[science_name .. "-science-pack"],
        flow_color = utils.science_colors[science_name .. "-science-pack"],
        icon = "__hyperlanes-modpack__/graphics/icons/data/" .. science_name .. "-analyzed.png",
        auto_barrel = false,
        draw_as_glow = true,
    }
    local analyzed_datacell = {
        type = "item",
        name = "hyperlanes-datacell-" .. science_name .. "-analyzed",
        -- icon = "__Moshine__/graphics/icons/data/datacell-cosmic-data.png",
        localised_name = "Datacell with [font=moshine-data][color=#" .. utils.science_colors_hex[science_name .. "-science-pack"] .. "]" .. utils.science_data_names[science_name .. "-science-pack"] .. "_analyzed.data" .. "[/color][/font]",
        icons = {
            {
                icon = "__Moshine__/graphics/icons/data/datacell-empty.png"
            },
            {
                icon = "__hyperlanes-modpack__/graphics/icons/data/" .. science_name .. "-analyzed.png",
                scale = 0.275,
                shift = {0, -2.5}
            },
        },
        subgroup = "moshine-datacells",
        order = utils.science_order[science_name .. "-science-pack"],
        inventory_move_sound = item_sounds.module_inventory_move,
        pick_sound = item_sounds.module_inventory_pickup,
        drop_sound = item_sounds.module_inventory_move,
        default_import_location = "moshine",
        --durability = 1,
        --durability_description_key = "description.science-pack-remaining-amount-key",
        --factoriopedia_durability_description_key = "description.factoriopedia-science-pack-remaining-amount-key",
        --durability_description_value = "description.science-pack-remaining-amount-value",
        stack_size = 200,
        weight = 0.5*kg,
    }
    local analyzed_datacell_recipe = {
        type = "recipe",
        name = "hyperlanes-datacell-" .. science_name .. "-analyzed",
        -- icon = "__Moshine__/graphics/icons/data/datacell-cosmic-data.png",
        localised_name = "Datacell: [font=moshine-data][color=#" .. utils.science_colors_hex[science_name .. "-science-pack"] .. "]" .. utils.science_data_names[science_name .. "-science-pack"] .. "_analyzed.data" .. "[/color][/font] loading",
        categories = {"data-processing"},
        subgroup = "moshine-datacells",
        order = utils.science_order[science_name .. "-science-pack"],
        hide_from_player_crafting = true,
        energy_required = 1.0,
        ingredients = {
            {type = "item", name = "datacell-empty", amount = 1, ignored_by_stats = 1},
            {type = "fluid", name = "hyperlanes-" .. science_name .. "-data-analyzed", amount = 100, ignored_by_stats = 100},
        },
        results = {{type = "item", name = "hyperlanes-datacell-" .. science_name .. "-analyzed", amount = 1, ignored_by_stats = 1}},
        allow_productivity = false,
        auto_recycle = false,
        enabled = false,
        crafting_machine_tint = {primary = {255, 63, 63}},
    }
    local analyzed_emptying_datacell_recipe = {
        type = "recipe",
        name = "hyperlanes-datacell-remove-" .. science_name .. "-analyzed",
        -- icon = "__Moshine__/graphics/icons/data/datacell-cosmic-data-remove.png",
        localised_name = "Datacell: [font=moshine-data][color=#" .. utils.science_colors_hex[science_name .. "-science-pack"] .. "]" .. utils.science_data_names[science_name .. "-science-pack"] .. "_analyzed.data" .. "[/color][/font] unloading",
        icons = {
            {
                icon = "__hyperlanes-modpack__/graphics/icons/empty.png",
            },
            {
                icon = "__Moshine__/graphics/icons/data/datacell-empty.png",
                scale = 0.35,
                shift = {-4, -4},
                floating = true
            },
            {
                icon = "__hyperlanes-modpack__/graphics/icons/data/" .. science_name .. "-analyzed.png",
                scale = 0.42,
                shift = {4, 4},
                floating = true,
            },
        },
        categories = {"data-processing"},
        subgroup = "moshine-datacells",
        order = utils.science_order[science_name .. "-science-pack"],
        hide_from_player_crafting = true,
        hide_from_stats = true,
        energy_required = 1.0,
        ingredients = {
            {type = "item", name = "hyperlanes-datacell-" .. science_name .. "-analyzed", amount = 1, ignored_by_stats = 1},
        },
        results = {
            {type = "item", name = "datacell-empty", amount = 1, ignored_by_stats = 1},
            {type = "fluid", name = "hyperlanes-" .. science_name .. "-data-analyzed", amount = 100, ignored_by_stats = 100},
        },
        allow_productivity = false,
        auto_recycle = false,
        enabled = false,
        crafting_machine_tint = {primary = {255, 63, 63}},
    }



    data:extend({
        data_fluid,
        data_recipe,
        datacell,
        datacell_recipe,
        emptying_datacell_recipe,
        data_unlock_tech,
        data_infinite_tech,
        analyzing_plant,
        analyzed_data_fluid,
        analyzed_datacell,
        analyzed_datacell_recipe,
        analyzed_emptying_datacell_recipe
    })
end




local science_prod_bonuses = {
    ["automation"] = {
        0.025,
        "assembling-machine-1",
        "assembling-machine-2",
        "assembling-machine-3",
        "planetaris-assembling-machine-4",
        "burner-inserter",
        "inserter",
        "fast-inserter",
        "bulk-inserter",
        "stack-inserter",
        "long-handed-inserter",
        "long-stack-inserter"
    },
    ["logistic"] = {
        0.025,
        "transport-belt",
        "fast-transport-belt",
        "express-transport-belt",
        "turbo-transport-belt",
        "planetaris-hyper-transport-belt",
        "underground-belt",
        "fast-underground-belt",
        "express-underground-belt",
        "turbo-underground-belt",
        "planetaris-hyper-underground-belt",
        "splitter",
        "fast-splitter",
        "express-splitter",
        "turbo-splitter",
        "planetaris-hyper-splitter",
    },
    ["military"] = {
        0.025,
        "gun-turret",
        "rocket-turret",
        "laser-turret",
        "railgun-turret",
        "firearm-magazine",
        "piercing-rounds-magazine",
        "uranium-rounds-magazine",
        "plutonium-rounds-magazine",
        "rocket",
        "explosive-rocket",
        "atomic-bomb",
        "fusion-missile",
        "railgun-ammo",
        "artillery-shell"
    },
    ["chemical"] = {
        0.025,
        "basic-oil-processing",
        "advanced-oil-processing",
        "plastic-bar",
        "maraxsis-smelt-microplastics",
        "plastic-from-wood",
        "planetaris-plastic-bar",
        "planetaris-cactus-plastic-washing",
        "planetaris-mycelia-plastic",
        "bioplastic",
        "nitric-acid-plastic",
        "polyvinyl-chloride",
        "sulfur",
        "maraxsis-geothermal-sulfur",
        "planetaris-sulfur",
        "planetaris-sapphire-to-sulfur-particle-manipulation",
        "biosulfur",
        "explosives"
    },
    ["space"] = {
        0.025,
        "metallic-asteroid-crushing",
        "advanced-metallic-asteroid-crushing",
        "oxide-asteroid-crushing",
        "advanced-oxide-asteroid-crushing",
        "carbonic-asteroid-crushing",
        "advanced-carbonic-asteroid-crushing",

        "thruster-fuel",
        "thruster-oxidizer",
        "planet-crucible-thruster-fuel",
        "planet-crucible-thruster-oxidizer",
        "plasmafuel",
        "fluorofuel"
    },
    ["production"] = {
        0.025,
        "rail",
        "rail-ramp",
        "rail-minimal",
        "rail-ramp-minimal",
        "rail-support",
        "locomotive",
        "rubia-armored-locomotive",
        "space-locomotive",
        "cargo-wagon",
        "rubia-armored-cargo-wagon",
        "space-cargo-wagon",
        "fluid-wagon",
        "rubia-armored-fluid-wagon",
        "space-fluid-wagon",

        "stone-furnace",
        "steel-furnace",
        "electric-furnace"
    },
    ["utility"] = {
        0.025,
        "logistic-robot",
        "construction-robot",
        "lead-logistic-robot",
        "lead-construction-robot",
        "fusion-logistic-robot",
        "fusion-construction-robot",
        "planetaris-logistic-robowasp",
        "roboport",
        "active-provider-chest",
        "passive-provider-chest",
        "storage-chest",
        "buffer-chest",
        "requester-chest"
    },
    ["electromagnetic"] = {
        0.025,
        "recycler",
        "electromagnetic-plant",
        "accumulator",

        "scrap-recycling",
        "holmium-solution",
        "holmium-plate",
        "electrolyte",
        "superconductor",
        "supercapacitor",
        "hyperlanes-fulgora-magnet",
    },
    ["agricultural"] = {
        0.025,
        "biochamber",
        "agricultural-tower",

        "yumako-processing",
        "jellynut-processing",
        "carbon-fiber",
        "bioflux",
        "pentapod-egg",
        "nutrients-from-bioflux",
        "nutrients-from-yumako-mash",
        "nutrients-from-spoilage",
        "iron-bacteria-cultivation",
        "oxygenated-iron-bacteria-cultivation",
        "copper-bacteria-cultivation",
        "oxygenated-copper-bacteria-cultivation",
        "artificial-yumako-soil",
        "artificial-jellynut-soil",
        "overgrowth-yumako-soil",
        "overgrowth-jellynut-soil",
    },
    ["metallurgic"] = {
        0.025,
        "big-mining-drill",
        "foundry",

        "carbon",
        "tungsten-plate",
        "tungsten-carbide",
        "molten-iron-from-lava",
        "iron-ore-melting",
        "molten-copper-from-lava",
        "copper-ore-melting",
        "acid-neutralisation",
        "steam-condensation",
        "simple-coal-liquefaction",
        "casting-low-density-structure",
        "casting-low-density-structure-aluminum",
        "cliff-explosives",
        "coal-liquefaction"
    },
    ["battlefield"] = {
        0.025,
        "forge",

        "explosives-gunpowder",
        "grenade-gunpowder",
        "engine-unit-gunpowder",
        "gunpowder-carbon",
        "hydrogen-sulfide-electrolysis",
        "hydrogen-sulfide-carbon-extraction",
        "plastic-hydrogen-sulfide",
        "rocket-fuel-sulfur",
        "nickel-extraction",
        "advanced-nickel-processing",
        "firearm-magazine-nickel",
        "piercing-rounds-catalyzing",
        "battery-nickel",
        "nickel-sulfide-reduction",
    },
    ["hyperlanes-radiation"] = {
        0.025,
        "cerys-nuclear-scrap-recycling",
        "cerys-nitrogen-rich-mineral-processing",
        "methane-ice-dissociation",
        "nitrogen-nitric-acid",
        "cerys-nitric-acid",
        "cerys-processing-units-from-nitric-acid",
        "cerys-explosives-from-ammonium-nitrate",
        "mixed-oxide-fuel-cell",
        "mixed-oxide-cell-reprocessing",
        "mixed-oxide-waste-centrifuging",
        "uranium-processing",
        "kovarex-enrichment-process",
        "hyperlanes-elementary-catalyst",
        "hyperlanes-advanced-material-microsuspension",
        "plutonium-fuel"
    },
    ["planet-crucible"] = {
        0.025,
        "planet-crucible-kiln",
        "planet-crucible-pressure-forge",

        "planet-crucible-emulsion-processing",
        "planet-crucible-alum",
        "planet-crucible-hydraulic-fluid",
        "planet-crucible-skarn-smelting-basic",
        "planet-crucible-skarn-processing-concrete",
        "planet-crucible-skarn-processing-iron",
        "planet-crucible-skarn-processing-copper",
        "planet-crucible-skarn-processing-emery",
        "planet-crucible-hydrogen",
        "planet-crucible-denatured-hydrogen",
        "planet-crucible-hydrogen-metallization",
        "planet-crucible-hydrogen-plate-stabilization",
        "planet-crucible-hydrogen-plate-containment",
        "planet-crucible-hydrogen-remetallization"
    },
    ["interstellar"] = {
        0.025,
        "muluna-microcellular-plastic",

        "muluna-telescope-observation-nauvis",
        "muluna-telescope-observation-vulcanus",
        "muluna-telescope-observation-gleba",
        "muluna-telescope-observation-fulgora",
        "muluna-telescope-observation-castra",
        "muluna-telescope-observation-cerys",
        "muluna-telescope-observation-crucible",
        "muluna-telescope-observation-muluna",
        "muluna-telescope-observation-arig",
        "muluna-telescope-observation-muria",
        "muluna-telescope-observation-rubia",
        "muluna-telescope-observation-hyarion",
        "muluna-telescope-observation-moshine",
        "muluna-telescope-observation-aquilo",
        "muluna-telescope-observation-maraxsis",
        "muluna-telescope-observation-paracelsin",
        "muluna-telescope-observation-tellus",
        "muluna-telescope-observation-vesta",
        "muluna-telescope-observation-carna",
        "muluna-telescope-observation-space-platform",
        "muluna-telescope-observation-panglia",
    },
    ["planetaris-compression"] = {
        0.025,
        "planetaris-sifter",
        "planetaris-press",
        "condensing-agricultural-tower",

        "hyperlanes-sealant",
        "planetaris-cactus-wood",
        "planetaris-compression-cactus-wood",
        "planetaris-sand-sifting",
        "planetaris-advanced-sand-sifting",
        "planetaris-advanced-pure-sand-sifting",
        "planetaris-glass-panel",
        "planetaris-heavy-glass",
        "planetaris-sandstone-brick",
        "planetaris-raw-quartz",
        "planetaris-landfill-compression",
        "planetaris-advanced-heavy-oil-cracking",
        "planetaris-cactus-plastic-bar",
        "planetaris-raw-diamond",
        "planetaris-sandstone-foundation",
        "planetaris-silica"
    },
    ["acidworking"] = {
        0.025,
        "acidworking-plant",
        "smelting-plant",
        "fungicultural-tower",
        "biovat",

        "eschatotaxite-paste",
        "nutrients-from-eschatotaxite-sprout",
        "acidophile-lichen-cultivation",
        "nutrients-from-acidophile-lichen",
        "chloric-fuel",
        "crude-oil-from-eschatotaxite-paste",
        "hydrogenated-oil-processing",
        "hyperlanes-purified-lead",
        "muria-lead-plate",
        "molten-lead",
        "casting-lead",
        "lead-pellets",
        "casting-lead-pellets",
        "sulfuric-acid",
        "cerys-nitric-acid",
        "nitrogen-nitric-acid",
        "hydrogen-chloride",
        "sulfur-chloride-salt-redox",
        "hydrogen-chloride-from-spoilage",
        "hydrogen-chloride-from-biter-egg",
        "hyperlanes-superacid",
        "anti-corrosion-cladding",
        "casting-anti-corrosion-cladding"
    },
    ["biorecycling"] = {
        0.025,
        "biorecycling-plant",
        "rubia-wind-turbine",
        "garbo-grabber",

        "rubia-bacteria-A",
        "rubia-bacteria-B",
        "biorecycle-bacteria-A-ferric-scrap",
        "biorecycle-bacteria-A-firearm-magazine",
        "biorecycle-bacteria-A-cupric-scrap",
        "biorecycle-bacteria-A-engine",
        "biorecycle-bacteria-B-cupric-scrap",
        "biorecycle-bacteria-B-processing-unit",
        "biorecycle-bacteria-B-rail",
        "biorecycle-bacteria-AB-elec-engine",
        "biorecycle-scrapapalooza",
        "assisted-frothing",
        "craptonite-casting",
        "rubia-holmium-craptalysis",
        "rubia-nutrients-from-sludge",
        "hyperlanes-metamaterial-microsuspension",
    },
    ["rubia-biofusion"] = {
        0.050,
        "rubia-nutrients-from-sludge",
        "nutrients-from-spoilage",
        "nutrients-from-yumako-mash",
        "nutrients-from-bioflux",
        "planetaris-nutrients-from-chloroplast-mash",
        "planetaris-nutrients-from-mycelia",
        "nutrients-from-fish",
        "nutrients-from-biter-egg",
        "nutrients-from-co2",
        "maraxsis-nutrients-from-tropical-fish",
        "nutrient-materialization",
        "nutrients-from-acidophile-lichen",
        "nutrients-from-eschatotaxite-sprout",
    },
    -- ["planetaris-polishing"] = {
    --     0.02,
    --     "planetaris-polished-diamond",
    --     "planetaris-polished-emerald",
    --     "planetaris-polished-quartz",
    --     "planetaris-polished-ruby",
    --     "planetaris-polished-sapphire",
    --     "planetaris-polished-bismuth",
    --     "planetaris-polishing-compound",
    -- },
    ["planetaris-refraction"] = {
        0.025,
        "planetaris-assembling-machine-4",
        "planetaris-particle-manipulator",
        "planetaris-space-manufacturer",
        "planetaris-refraction-plant",
        "planetaris-refraction-generator",
        "planetaris-polisher",
        "hyarion-geode-mining-drill",

        "planetaris-fiber-optics-cable",
        "planetaris-advanced-raw-quartz",
        "planetaris-polished-diamond",
        "planetaris-polished-emerald",
        "planetaris-polished-quartz",
        "planetaris-polished-ruby",
        "planetaris-polished-sapphire",
        "planetaris-fluorite",
        "planetaris-charged-fluorite",
        "planetaris-ruby-laser",
        "planetaris-pure-light",
        "planetaris-fluorite-discharge",
        "planetaris-polished-bismuth",
        "planetaris-polishing-compound",
        "planetaris-simulating-unit",
        "planetaris-nanoscale-lens",
        "planetaris-crystalization-motor",
        "planetaris-unstable-gem",
        "planetaris-carbon-nanotube",
        "planetaris-advanced-carbon-nanotube"
    },
    ["hyperlanes-computation"] = {
        0.025,
        "data-processor",
        "data-extractor",
        "neural_computer",
        "opticalfiber-storage-tank",
        "optical-cable",
        "optical-cable-to-ground",
        "processing-grid",
        "webbed_processor_tile",

        "datacell-empty",
        "3d-data-storage",
        "glass",
        "magnet",
        "petroleum-from-sand-sulfur-steam-carbon",
        "datacell-equation",
        "model-unstable",
        "model-stable",
        "cosmic-data-outsignal-creation",
    },
    ["cryogenic"] = {
        0.025,
        "cryogenic-plant",
        "fusion-reactor",
        "foundation",
        "ice-platform",
        "muluna-big-rocket-silo",

        "ammonia-rocket-fuel",
        "ammoniacal-solution-separation",
        "lithium",
        "lithium-plate",
        "planetaris-lithium-plate",
        "fluoroketone",
        "hyperlanes-supercooled-magnet",
        "hyperlanes-volatile-catalyst",
        "hyperlanes-loaded-simulating-unit",
        "quantum-processor",
        "biter-egg"
    },
    ["hydraulic"] = {
        0.025,
        "maraxsis-hydro-plant",
        "maraxsis-fishing-tower",
        "maraxsis-pressure-dome",
        "quality-module",
        "quality-module-2",
        "quality-module-3",

        "maraxsis-atmosphere",
        "salt",
        "maraxsis-salt-filter",
        "maraxsis-brackish-water",
        "maraxsis-salt-filter-cleaning",
        "maraxsis-limestone-crushing",
        "maraxsis-fish-food",
        "maraxsis-glass-panes",
        "hyperlanes-bioslurry",
        "maraxsis-nutrients-from-tropical-fish",
        "maraxsis-microplastics",
        "maraxsis-ooozma-confinement-cell",
        "maraxsis-super-sealant-substance",
        "hyperlanes-bioslurry",
        "maraxsis-supercritical-steam",
        "maraxsis-omega-3"
    },
    ["galvanization"] = {
        0.025,
        "mechanical-plant",
        "electrochemical-plant",
        "pressure-turbine",
        "zinc-pipe",
        "zinc-pipe-to-ground",
        "zinc-storage-tank",
        "zinc-pump",
        "macerator",

        "tetrahedrite-processing",
        "tetrahedrite-melting",
        "sphalerite-processing",
        "sphalerite-melting",
        "cryovolcanic-mixture-separation",
        "advanced-cryovolcanic-mixture-separation",
        "hyperlanes-microcellular-filter",
        "zinc-leaching",
        "zinc-purification",
        "zinc",
        "zinc-plate",
        "zinc-solder",
        "zinc-rivets",
        "hydrogen-fluoride",
        "electric-coil",
        "casting-galvanized-steel-plate",
        "hyperlanes-bose-einstein-condensate"
    },
    -- ["planetaris-bioengineering"] = {
    --     0.02,
    --     "planetaris-chloroplast-processing",
    --     "planetaris-mycelia-processing",
    --     "planetaris-root",
    --     "planetaris-bioassembler-seed",
    --     "artificial-yumako-soil",
    --     "planetaris-artificial-chlorophyll-soil",
    --     "artificial-jellynut-soil",
    --     "planetaris-artificial-mycelia-soil",
    -- },
    ["planetaris-pathological"] = {
        0.025,
        "planetaris-root",
        "planetaris-bioassembler-seed",
        "planetaris-incubator",

        "planetaris-compost",
        "planetaris-mycelia-compost",
        "planetaris-compost-bioflux",
        "planetaris-chloroplast-processing",
        "planetaris-chlorophyll-mashing",
        "planetaris-mycelia-processing",
        "planetaris-artificial-chlorophyll-soil",
        "planetaris-artificial-mycelia-soil",
        "planetaris-overgrowth-chlorophyll-soil",
        "planetaris-overgrowth-mycelia-soil",
        "planetaris-pesticide",
        "planetaris-artificial-heart",
        "planetaris-polimer-skin",
        "planetaris-magnesium-bacteria-cultivation",
        "planetaris-magnesium-sheet",
        "planetaris-mycelia-composite",
        "planetaris-seed-compound",
        "planetaris-wasp-egg",
        "planetaris-tellurian-parasite",
        "planetaris-nauvian-parasite",
        "planetaris-glebian-parasite",
        "planetaris-parasite-nest",
        "planetaris-carbolyte-melting",
        "planetaris-carbolyte-separation",
        "planetaris-holmiumnite-electrolysis",
        "planetaris-cactus-mash",
        "planetaris-unstable-crystal-manipulation"
    },
    ["gas-manipulation"] = {
        0.025,
        "vesta-electrolyzer",
        "combustion-furnace",
        "heating-conductor",
        "vesta-foundation",
        "supermagnet",

        "ske_liquid_nitrogen",
        "hyperlanes-aerated-water",
        "ske_algea_water",
        "ske_algea_clump_stonite",
        "ske_brine_vesta",
        "calcized-iron-plate",
        "calcized-copper-plate",
        "nutrients-from-co2",
        "ceramic",
        "ske_mesh",
        "ske_water_filter",
        "ske_algea_clump",
        "ske_algea_filter_cleaning",
        "ske_algea_clump_iron",
        "ske_algea_clump_copper",
        "ske_algea_clump_petrite",
        "ske_ammonia_chilled_plate",
        "ske_heavy_solution",
        "ske_vesta_electrolyte",
        "ske_algea_clump_tritium",
        "ske_algea_clump_agitated",
        "ske_algea_clump_iritite",
        "ske_algea_clump_iridium",
        "ske_algea_clump_rare",
        "ske_algea_clump_holmium",
        "ske_algea_rare_holmium_treatment",
        "iridium-plate",
        "ske_supermagnetic",
        "ske_crude_solution",
        "ske_crude_sludge",
        "ske_crude_oil",
        "ske_lithium",
        "ske_heavy_water",
        "ske_hot_heavy_water",
        "ske_hot_lithium",
        "deuterium",
        "tritium",
        
        "fusion-missile",
        "fluorofuel",
        "plasmafuel",
    },
    ["carnal"] = {
        0.025,
        "salvaging-cluster",
        "salvaging-cluster-for-chunks",
        "carna-intenseplasma",
        "carna-intensecoolant",
        "plasma-chunk",
        "molybdenum-miner",
        "molybdenum-plate",
        "molybdenum-molten",
        "casting-molybdenum",
        "molybdenum-core",
        "molybdenum-airpump",
        "pump-oxygen",
        "pump-hydrogen",
        "algite-ore",
        "algite-iron-alloy",
        "algite-aura-core",
        "emf-core-mk01",
        "algite-assembler",
        "algite-knowledge-chamber",
        "carnal-data",
        "carnal-life-codex",
        "stingfrond-processing",
        "carna-richwater1",
        "slipstack-carnabreed-seed-manufacturing",
        "biologicalpolymer",
        "emf-core-mk02",
        "feron-ore",
        "feron-molybdenum-alloy",
        "feron-e-core",
        "feron-assembler",
        "feron-biochamber",
        "carna-carnalenergy",
        "processor-capsule",
        "processor-capsule-advanced-computer",
        "EMF-gas",
        "processor-capsule-science-computer",
        "exotic-seed",
        "exoticia-seed-manufacturing",
        "carnal-energy-crystal",
        "carnalenergy-from-crystal",
        "carnal-energy-seed",
    },
    ["promethium"] = {
        0.050,
        "automation-science-pack",
        "logistic-science-pack",
        "military-science-pack",
        "chemical-science-pack",
        "production-science-pack",
        "utility-science-pack",
        "space-science-pack",
        "metallurgic-science-pack",
        "agricultural-science-pack",
        "electromagnetic-science-pack",
        "battlefield-science-pack",
        "cerysian-science-pack",
        "hyperlanes-radiation-science-pack",
        "planet-crucible-science-pack",
        "interstellar-science-pack",
        "planetaris-compression-science-pack",
        "biorecycling-science-pack",
        "inert-acidworking-science-pack",
        "planetaris-polishing-science-pack",
        "planetaris-refraction-science-pack",
        "hyperlanes-computation-science-pack",
        "cryogenic-science-pack",
        "hydraulic-science-pack",
        "gas-manipulation-science-pack",
        "planetaris-bioengineering-science-pack",
        "planetaris-pathological-science-pack",
        "galvanization-science-pack",
        "promethium-science-pack"
    },
}

for index, science_name in ipairs(utils.data_analysis_sciences) do
    if science_prod_bonuses[science_name] then
        for index2, recipe_name in ipairs(science_prod_bonuses[science_name]) do
            if index2 ~= 1 then
                table.insert(
                    data.raw["technology"]["hyperlanes-" .. science_name .. "-data-infinite"].effects,
                    {
                        type = "change-recipe-productivity",
                        recipe = recipe_name,
                        change = science_prod_bonuses[science_name][1]
                    }
                )
            end
        end
    end
end