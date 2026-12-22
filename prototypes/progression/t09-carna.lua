local utils = require("__hyperlanes-modpack__/utils")


local pfuel_barreling_tech = {
    type = "technology",
    name = "hyperlanes-plasma-fuel-barreling",
    icon_size = 256,
    icon = "__hyperlanes-modpack__/graphics/technology/tech-placeholder.png",
    effects = {
        {
            type = "unlock-recipe",
            recipe = "plasmafuel-barrel"
        },
        {
            type = "unlock-recipe",
            recipe = "empty-plasmafuel-barrel"
        },
        {
            type = "unlock-recipe",
            recipe = "fluorofuel-barrel"
        },
        {
            type = "unlock-recipe",
            recipe = "empty-fluorofuel-barrel"
        },
    },
    unit =
    {
        count = utils.t9_spcost_bigtech,
        ingredients = utils.t9_sp_carna,
        time = 60
    },
    prerequisites = {"carnal-science-pack"},
    order = "c-a",
    essential = false
}
data:extend({pfuel_barreling_tech})