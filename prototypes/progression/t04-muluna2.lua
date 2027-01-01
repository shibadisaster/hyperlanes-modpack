local utils = require("__hyperlanes-modpack__/utils")


local fuel_barreling_tech = {
    type = "technology",
    name = "hyperlanes-fuel-barreling",
    icon_size = 256,
    icon = "__hyperlanes-modpack__/graphics/technology/tech-placeholder.png",
    effects = {
        {
            type = "unlock-recipe",
            recipe = "thruster-fuel-barrel"
        },
        {
            type = "unlock-recipe",
            recipe = "empty-thruster-fuel-barrel"
        },
        {
            type = "unlock-recipe",
            recipe = "thruster-oxidizer-barrel"
        },
        {
            type = "unlock-recipe",
            recipe = "empty-thruster-oxidizer-barrel"
        },
    },
    unit =
    {
        count = utils.t3_spcost_bigtech,
        ingredients = utils.t4_sp,
        time = 60
    },
    prerequisites = {"electromagnetic-science-pack", "agricultural-science-pack", "metallurgic-science-pack"},
    order = "c-a",
    essential = false
}
data:extend({fuel_barreling_tech})