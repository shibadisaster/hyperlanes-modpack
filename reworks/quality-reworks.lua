data.raw["quality"]["legendary"].next = "mythic"
data.raw["quality"]["legendary"].next_probability = 0.0
data.raw["quality"]["legendary"].chain_probability = 0.0

data.raw["quality"]["broken"].next = "normal"
data.raw["quality"]["broken"].next_probability = 10.0 -- 10x as likely to upgrade quality
data.raw["quality"]["broken"].chain_probability = 0.0

data.raw["quality"]["mythic"].next = "ethereal"
data.raw["quality"]["mythic"].next_probability = 0.0
data.raw["quality"]["mythic"].chain_probability = 0.0

table.insert(data.raw["technology"]["speed-module"].effects, {
    type = "unlock-quality",
    quality = "broken"
})


-- Quality degradation
data.raw["quality"]["normal"].previous_probability = 1.0
data.raw["quality"]["uncommon"].previous_probability = 0.5 ^ 1
data.raw["quality"]["rare"].previous_probability = 0.5 ^ 2
data.raw["quality"]["epic"].previous_probability = 0.5 ^ 3
data.raw["quality"]["legendary"].previous_probability = 0.5 ^ 4
data.raw["quality"]["mythic"].previous_probability = 0.5 ^ 5
data.raw["quality"]["ethereal"].previous_probability = 0.5 ^ 6

data.raw["quality"]["normal"].previous_chain_probability = 0.0
data.raw["quality"]["uncommon"].previous_chain_probability = 0.0
data.raw["quality"]["rare"].previous_chain_probability = 0.0
data.raw["quality"]["epic"].previous_chain_probability = 0.0
data.raw["quality"]["legendary"].previous_chain_probability = 0.0
data.raw["quality"]["mythic"].previous_chain_probability = 0.0
data.raw["quality"]["ethereal"].previous_chain_probability = 0.0

-- Rework to prevent chained probability increases to make builds forwards-compatible without having to deal with the extra complexity?
data.raw["quality"]["normal"].chain_probability = 0.0
data.raw["quality"]["uncommon"].chain_probability = 0.0
data.raw["quality"]["rare"].chain_probability = 0.0
data.raw["quality"]["epic"].chain_probability = 0.0
data.raw["quality"]["legendary"].chain_probability = 0.0
data.raw["quality"]["mythic"].chain_probability = 0.0
data.raw["quality"]["ethereal"].chain_probability = 0.0



-- Quality properties
data.raw["quality"]["broken"].color = {152, 52, 52}
data.raw["quality"]["uncommon"].color = {21, 81, 29}
data.raw["quality"]["rare"].color = {16, 65, 112}
data.raw["quality"]["epic"].color = {125, 0, 163}
data.raw["quality"]["legendary"].color = {204, 119, 0}
data.raw["quality"]["mythic"].color =  {230, 0, 0}
data.raw["quality"]["ethereal"].color = {0, 255, 183}

data.raw["quality"]["normal"].icon = "__hyperlanes-modpack__/graphics/icons/q1.png"
data.raw["quality"]["uncommon"].icon = "__hyperlanes-modpack__/graphics/icons/q2.png"
data.raw["quality"]["rare"].icon = "__hyperlanes-modpack__/graphics/icons/q3.png"
data.raw["quality"]["epic"].icon = "__hyperlanes-modpack__/graphics/icons/q4.png"
data.raw["quality"]["legendary"].icon = "__hyperlanes-modpack__/graphics/icons/q5.png"
data.raw["quality"]["mythic"].icon =  "__hyperlanes-modpack__/graphics/icons/q6.png"
data.raw["quality"]["ethereal"].icon = "__hyperlanes-modpack__/graphics/icons/q7.png"

data.raw["quality"]["uncommon"].level = 2
data.raw["quality"]["rare"].level = 4
data.raw["quality"]["epic"].level = 6
data.raw["quality"]["legendary"].level = 8
data.raw["quality"]["mythic"].level = 10
data.raw["quality"]["ethereal"].level = 12

data.raw["quality"]["broken"].default_multiplier = 0.1
data.raw["quality"]["uncommon"].default_multiplier = 1.5
data.raw["quality"]["rare"].default_multiplier = 2.0
data.raw["quality"]["epic"].default_multiplier = 2.5
data.raw["quality"]["legendary"].default_multiplier = 3.0
data.raw["quality"]["mythic"].default_multiplier = 3.5
data.raw["quality"]["ethereal"].default_multiplier = 4.0

data.raw["quality"]["uncommon"].mining_drill_resource_drain_multiplier = 1.0 / 2.0
data.raw["quality"]["rare"].mining_drill_resource_drain_multiplier = 1.0 / 4.0
data.raw["quality"]["epic"].mining_drill_resource_drain_multiplier = 1.0 / 8.0
data.raw["quality"]["legendary"].mining_drill_resource_drain_multiplier = 1.0 / 16.0
data.raw["quality"]["mythic"].mining_drill_resource_drain_multiplier = 1.0 / 32.0
data.raw["quality"]["ethereal"].mining_drill_resource_drain_multiplier = 1.0 / 64.0

data.raw["quality"]["broken"].beacon_power_usage_multiplier = 10.0
data.raw["quality"]["uncommon"].beacon_power_usage_multiplier = 0.8 ^ 1
data.raw["quality"]["rare"].beacon_power_usage_multiplier = 0.8 ^ 2
data.raw["quality"]["epic"].beacon_power_usage_multiplier = 0.8 ^ 3
data.raw["quality"]["legendary"].beacon_power_usage_multiplier = 0.8 ^ 4
data.raw["quality"]["mythic"].beacon_power_usage_multiplier = 0.8 ^ 5
data.raw["quality"]["ethereal"].beacon_power_usage_multiplier = 0.8 ^ 6

data.raw["quality"]["uncommon"].beacon_module_slots_bonus = 0
data.raw["quality"]["rare"].beacon_module_slots_bonus = 0
data.raw["quality"]["epic"].beacon_module_slots_bonus = 0
data.raw["quality"]["legendary"].beacon_module_slots_bonus = 0
data.raw["quality"]["mythic"].beacon_module_slots_bonus = 0
data.raw["quality"]["ethereal"].beacon_module_slots_bonus = 1

data.raw["quality"]["uncommon"].mining_drill_module_slots_bonus = 1
data.raw["quality"]["rare"].mining_drill_module_slots_bonus = 2
data.raw["quality"]["epic"].mining_drill_module_slots_bonus = 3
data.raw["quality"]["legendary"].mining_drill_module_slots_bonus = 4
data.raw["quality"]["mythic"].mining_drill_module_slots_bonus = 5
data.raw["quality"]["ethereal"].mining_drill_module_slots_bonus = 6

data.raw["quality"]["uncommon"].lab_module_slots_bonus = 1
data.raw["quality"]["rare"].lab_module_slots_bonus = 2
data.raw["quality"]["epic"].lab_module_slots_bonus = 3
data.raw["quality"]["legendary"].lab_module_slots_bonus = 4
data.raw["quality"]["mythic"].lab_module_slots_bonus = 5
data.raw["quality"]["ethereal"].lab_module_slots_bonus = 6

data.raw["quality"]["broken"].localised_name = "Broken"
data.raw["quality"]["uncommon"].localised_name = "Enhanced"
data.raw["quality"]["rare"].localised_name = "Industrial-grade"
data.raw["quality"]["epic"].localised_name = "Precision-grade"
data.raw["quality"]["legendary"].localised_name = "Space-grade"
data.raw["quality"]["mythic"].localised_name = "Interstellar-grade"
data.raw["quality"]["ethereal"].localised_name = "Perfected"

data.raw["quality"]["broken"].fluid_wagon_capacity_multiplier = data.raw["quality"]["broken"].default_multiplier
data.raw["quality"]["uncommon"].fluid_wagon_capacity_multiplier = data.raw["quality"]["uncommon"].default_multiplier
data.raw["quality"]["rare"].fluid_wagon_capacity_multiplier = data.raw["quality"]["rare"].default_multiplier
data.raw["quality"]["epic"].fluid_wagon_capacity_multiplier = data.raw["quality"]["epic"].default_multiplier
data.raw["quality"]["legendary"].fluid_wagon_capacity_multiplier = data.raw["quality"]["legendary"].default_multiplier
data.raw["quality"]["mythic"].fluid_wagon_capacity_multiplier = data.raw["quality"]["mythic"].default_multiplier
data.raw["quality"]["ethereal"].fluid_wagon_capacity_multiplier = data.raw["quality"]["ethereal"].default_multiplier

data.raw["quality"]["broken"].inventory_size_multiplier = data.raw["quality"]["broken"].default_multiplier
data.raw["quality"]["uncommon"].inventory_size_multiplier = data.raw["quality"]["uncommon"].default_multiplier
data.raw["quality"]["rare"].inventory_size_multiplier = data.raw["quality"]["rare"].default_multiplier
data.raw["quality"]["epic"].inventory_size_multiplier = data.raw["quality"]["epic"].default_multiplier
data.raw["quality"]["legendary"].inventory_size_multiplier = data.raw["quality"]["legendary"].default_multiplier
data.raw["quality"]["mythic"].inventory_size_multiplier = data.raw["quality"]["mythic"].default_multiplier
data.raw["quality"]["ethereal"].inventory_size_multiplier = data.raw["quality"]["ethereal"].default_multiplier

data.raw["quality"]["broken"].cargo_wagon_inventory_size_multiplier = data.raw["quality"]["broken"].default_multiplier
data.raw["quality"]["uncommon"].cargo_wagon_inventory_size_multiplier = data.raw["quality"]["uncommon"].default_multiplier
data.raw["quality"]["rare"].cargo_wagon_inventory_size_multiplier = data.raw["quality"]["rare"].default_multiplier
data.raw["quality"]["epic"].cargo_wagon_inventory_size_multiplier = data.raw["quality"]["epic"].default_multiplier
data.raw["quality"]["legendary"].cargo_wagon_inventory_size_multiplier = data.raw["quality"]["legendary"].default_multiplier
data.raw["quality"]["mythic"].cargo_wagon_inventory_size_multiplier = data.raw["quality"]["mythic"].default_multiplier
data.raw["quality"]["ethereal"].cargo_wagon_inventory_size_multiplier = data.raw["quality"]["ethereal"].default_multiplier

data.raw["quality"]["broken"].module_speed_multiplier = 0.5
data.raw["quality"]["uncommon"].module_speed_multiplier = 1.25
data.raw["quality"]["rare"].module_speed_multiplier = 1.50
data.raw["quality"]["epic"].module_speed_multiplier = 1.75
data.raw["quality"]["legendary"].module_speed_multiplier = 2.00
data.raw["quality"]["mythic"].module_speed_multiplier = 2.25
data.raw["quality"]["ethereal"].module_speed_multiplier = 2.50

data.raw["quality"]["broken"].module_productivity_multiplier = 0.5
data.raw["quality"]["uncommon"].module_productivity_multiplier = 1.25
data.raw["quality"]["rare"].module_productivity_multiplier = 1.50
data.raw["quality"]["epic"].module_productivity_multiplier = 1.75
data.raw["quality"]["legendary"].module_productivity_multiplier = 2.00
data.raw["quality"]["mythic"].module_productivity_multiplier = 2.25
data.raw["quality"]["ethereal"].module_productivity_multiplier = 2.50

data.raw["quality"]["broken"].module_consumption_multiplier = 0.5
data.raw["quality"]["uncommon"].module_consumption_multiplier = 1.25
data.raw["quality"]["rare"].module_consumption_multiplier = 1.50
data.raw["quality"]["epic"].module_consumption_multiplier = 1.75
data.raw["quality"]["legendary"].module_consumption_multiplier = 2.00
data.raw["quality"]["mythic"].module_consumption_multiplier = 2.25
data.raw["quality"]["ethereal"].module_consumption_multiplier = 2.50

data.raw["quality"]["broken"].module_quality_multiplier = 0.5
data.raw["quality"]["uncommon"].module_quality_multiplier = 1.25
data.raw["quality"]["rare"].module_quality_multiplier = 1.50
data.raw["quality"]["epic"].module_quality_multiplier = 1.75
data.raw["quality"]["legendary"].module_quality_multiplier = 2.00
data.raw["quality"]["mythic"].module_quality_multiplier = 2.25
data.raw["quality"]["ethereal"].module_quality_multiplier = 2.50

data.raw["quality"]["broken"].module_pollution_multiplier = 0.5
data.raw["quality"]["uncommon"].module_pollution_multiplier = 1.25
data.raw["quality"]["rare"].module_pollution_multiplier = 1.50
data.raw["quality"]["epic"].module_pollution_multiplier = 1.75
data.raw["quality"]["legendary"].module_pollution_multiplier = 2.00
data.raw["quality"]["mythic"].module_pollution_multiplier = 2.25
data.raw["quality"]["ethereal"].module_pollution_multiplier = 2.50

-- Broken quality stats
data.raw["quality"]["broken"].accumulator_capacity_multiplier = 0.1
data.raw["quality"]["broken"].module_speed_multiplier = 0.1
data.raw["quality"]["broken"].module_consumption_multiplier = 0.1
data.raw["quality"]["broken"].module_pollution_multiplier = 0.1
data.raw["quality"]["broken"].module_productivity_multiplier = 0.1
data.raw["quality"]["broken"].module_quality_multiplier = 0.1
data.raw["quality"]["broken"].science_capacity_multiplier = 0.1
data.raw["quality"]["broken"].spoil_ticks_multiplier = 0.5


-- Targets for quality bonuses
data.raw["lab"]["lab"].quality_affects_module_slots = true
data.raw["lab"]["biolab"].quality_affects_module_slots = true
data.raw["lab"]["cerys-lab"].quality_affects_module_slots = true
data.raw["lab"]["neural_computer"].quality_affects_module_slots = true
data.raw["lab"]["cryolab"].quality_affects_module_slots = true

data.raw["mining-drill"]["electric-mining-drill"].quality_affects_module_slots = true
data.raw["mining-drill"]["big-mining-drill"].quality_affects_module_slots = true
data.raw["mining-drill"]["hyarion-geode-mining-drill"].quality_affects_module_slots = true
data.raw["mining-drill"]["pumpjack"].quality_affects_module_slots = true

data.raw["beacon"]["beacon"].quality_affects_module_slots = true
data.raw["beacon"]["maraxsis-conduit"].quality_affects_module_slots = true


-- Enable negative quality
data.raw["lab"]["lab"].effect_receiver = data.raw["lab"]["lab"].effect_receiver or {}
data.raw["lab"]["lab"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["lab"]["biolab"].effect_receiver = data.raw["lab"]["biolab"].effect_receiver or {}
data.raw["lab"]["biolab"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["lab"]["cerys-lab"].effect_receiver = data.raw["lab"]["cerys-lab"].effect_receiver or {}
data.raw["lab"]["cerys-lab"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["lab"]["neural_computer"].effect_receiver = data.raw["lab"]["neural_computer"].effect_receiver or {}
data.raw["lab"]["neural_computer"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["lab"]["cryolab"].effect_receiver = data.raw["lab"]["cryolab"].effect_receiver or {}
data.raw["lab"]["cryolab"].effect_receiver.quality_limits = {low = -1000, high = 1000}

data.raw["mining-drill"]["electric-mining-drill"].effect_receiver = data.raw["mining-drill"]["electric-mining-drill"].effect_receiver or {}
data.raw["mining-drill"]["electric-mining-drill"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["mining-drill"]["big-mining-drill"].effect_receiver = data.raw["mining-drill"]["big-mining-drill"].effect_receiver or {}
data.raw["mining-drill"]["big-mining-drill"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["mining-drill"]["hyarion-geode-mining-drill"].effect_receiver = data.raw["mining-drill"]["hyarion-geode-mining-drill"].effect_receiver or {}
data.raw["mining-drill"]["hyarion-geode-mining-drill"].effect_receiver.quality_limits = {low = -1000, high = 1000}

data.raw["mining-drill"]["pumpjack"].effect_receiver = data.raw["mining-drill"]["pumpjack"].effect_receiver or {}
data.raw["mining-drill"]["pumpjack"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["mining-drill"]["pressure-turbine"].effect_receiver = data.raw["mining-drill"]["pressure-turbine"].effect_receiver or {}
data.raw["mining-drill"]["pressure-turbine"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["assembling-machine"]["oil-refinery"].effect_receiver = data.raw["assembling-machine"]["oil-refinery"].effect_receiver or {}
data.raw["assembling-machine"]["oil-refinery"].effect_receiver.quality_limits = {low = -1000, high = 1000}

data.raw["assembling-machine"]["assembling-machine-1"].effect_receiver = data.raw["assembling-machine"]["assembling-machine-1"].effect_receiver or {}
data.raw["assembling-machine"]["assembling-machine-1"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["assembling-machine"]["assembling-machine-2"].effect_receiver = data.raw["assembling-machine"]["assembling-machine-2"].effect_receiver or {}
data.raw["assembling-machine"]["assembling-machine-2"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["assembling-machine"]["assembling-machine-3"].effect_receiver = data.raw["assembling-machine"]["assembling-machine-3"].effect_receiver or {}
data.raw["assembling-machine"]["assembling-machine-3"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["assembling-machine"]["planetaris-assembling-machine-4"].effect_receiver = data.raw["assembling-machine"]["planetaris-assembling-machine-4"].effect_receiver or {}
data.raw["assembling-machine"]["planetaris-assembling-machine-4"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["assembling-machine"]["planetaris-space-manufacturer"].effect_receiver = data.raw["assembling-machine"]["planetaris-space-manufacturer"].effect_receiver or {}
data.raw["assembling-machine"]["planetaris-space-manufacturer"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["assembling-machine"]["maraxsis-hydro-plant"].effect_receiver = data.raw["assembling-machine"]["maraxsis-hydro-plant"].effect_receiver or {}
data.raw["assembling-machine"]["maraxsis-hydro-plant"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["assembling-machine"]["mechanical-plant"].effect_receiver = data.raw["assembling-machine"]["mechanical-plant"].effect_receiver or {}
data.raw["assembling-machine"]["mechanical-plant"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["assembling-machine"]["planetaris-bioassembler"].effect_receiver = data.raw["assembling-machine"]["planetaris-bioassembler"].effect_receiver or {}
data.raw["assembling-machine"]["planetaris-bioassembler"].effect_receiver.quality_limits = {low = -1000, high = 1000}

data.raw["furnace"]["stone-furnace"].effect_receiver = data.raw["furnace"]["stone-furnace"].effect_receiver or {}
data.raw["furnace"]["stone-furnace"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["furnace"]["steel-furnace"].effect_receiver = data.raw["furnace"]["steel-furnace"].effect_receiver or {}
data.raw["furnace"]["steel-furnace"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["furnace"]["electric-furnace"].effect_receiver = data.raw["furnace"]["electric-furnace"].effect_receiver or {}
data.raw["furnace"]["electric-furnace"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["assembling-machine"]["foundry"].effect_receiver = data.raw["assembling-machine"]["foundry"].effect_receiver or {}
data.raw["assembling-machine"]["foundry"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["assembling-machine"]["smelting-plant"].effect_receiver = data.raw["assembling-machine"]["smelting-plant"].effect_receiver or {}
data.raw["assembling-machine"]["smelting-plant"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["assembling-machine"]["combustion-furnace"].effect_receiver = data.raw["assembling-machine"]["combustion-furnace"].effect_receiver or {}
data.raw["assembling-machine"]["combustion-furnace"].effect_receiver.quality_limits = {low = -1000, high = 1000}

data.raw["assembling-machine"]["muluna-steam-crusher"].effect_receiver = data.raw["assembling-machine"]["muluna-steam-crusher"].effect_receiver or {}
data.raw["assembling-machine"]["muluna-steam-crusher"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["assembling-machine"]["crusher"].effect_receiver = data.raw["assembling-machine"]["crusher"].effect_receiver or {}
data.raw["assembling-machine"]["crusher"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["assembling-machine"]["crusher-2"].effect_receiver = data.raw["assembling-machine"]["crusher-2"].effect_receiver or {}
data.raw["assembling-machine"]["crusher-2"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["furnace"]["panglia_crusher"].effect_receiver = data.raw["furnace"]["panglia_crusher"].effect_receiver or {}
data.raw["furnace"]["panglia_crusher"].effect_receiver.quality_limits = {low = -1000, high = 1000}

data.raw["furnace"]["recycler"].effect_receiver = data.raw["furnace"]["recycler"].effect_receiver or {}
data.raw["furnace"]["recycler"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["assembling-machine"]["biorecycling-plant"].effect_receiver = data.raw["assembling-machine"]["biorecycling-plant"].effect_receiver or {}
data.raw["assembling-machine"]["biorecycling-plant"].effect_receiver.quality_limits = {low = -1000, high = 1000}

data.raw["assembling-machine"]["planetaris-press"].effect_receiver = data.raw["assembling-machine"]["planetaris-press"].effect_receiver or {}
data.raw["assembling-machine"]["planetaris-press"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["assembling-machine"]["planetaris-sifter"].effect_receiver = data.raw["assembling-machine"]["planetaris-sifter"].effect_receiver or {}
data.raw["assembling-machine"]["planetaris-sifter"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["assembling-machine"]["planetaris-polisher"].effect_receiver = data.raw["assembling-machine"]["planetaris-polisher"].effect_receiver or {}
data.raw["assembling-machine"]["planetaris-polisher"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["assembling-machine"]["planetaris-particle-manipulator"].effect_receiver = data.raw["assembling-machine"]["planetaris-particle-manipulator"].effect_receiver or {}
data.raw["assembling-machine"]["planetaris-particle-manipulator"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["assembling-machine"]["planetaris-refraction-plant"].effect_receiver = data.raw["assembling-machine"]["planetaris-refraction-plant"].effect_receiver or {}
data.raw["assembling-machine"]["planetaris-refraction-plant"].effect_receiver.quality_limits = {low = -1000, high = 1000}

data.raw["assembling-machine"]["chemical-plant"].effect_receiver = data.raw["assembling-machine"]["chemical-plant"].effect_receiver or {}
data.raw["assembling-machine"]["chemical-plant"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["assembling-machine"]["acidworking-plant"].effect_receiver = data.raw["assembling-machine"]["acidworking-plant"].effect_receiver or {}
data.raw["assembling-machine"]["acidworking-plant"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["assembling-machine"]["cryogenic-plant"].effect_receiver = data.raw["assembling-machine"]["cryogenic-plant"].effect_receiver or {}
data.raw["assembling-machine"]["cryogenic-plant"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["assembling-machine"]["electrochemical-plant"].effect_receiver = data.raw["assembling-machine"]["electrochemical-plant"].effect_receiver or {}
data.raw["assembling-machine"]["electrochemical-plant"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["assembling-machine"]["heating-conductor"].effect_receiver = data.raw["assembling-machine"]["heating-conductor"].effect_receiver or {}
data.raw["assembling-machine"]["heating-conductor"].effect_receiver.quality_limits = {low = -1000, high = 1000}

data.raw["assembling-machine"]["electromagnetic-plant"].effect_receiver = data.raw["assembling-machine"]["electromagnetic-plant"].effect_receiver or {}
data.raw["assembling-machine"]["electromagnetic-plant"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["assembling-machine"]["vesta-electrolyzer"].effect_receiver = data.raw["assembling-machine"]["vesta-electrolyzer"].effect_receiver or {}
data.raw["assembling-machine"]["vesta-electrolyzer"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["assembling-machine"]["supermagnet"].effect_receiver = data.raw["assembling-machine"]["supermagnet"].effect_receiver or {}
data.raw["assembling-machine"]["supermagnet"].effect_receiver.quality_limits = {low = -1000, high = 1000}

data.raw["assembling-machine"]["biochamber"].effect_receiver = data.raw["assembling-machine"]["biochamber"].effect_receiver or {}
data.raw["assembling-machine"]["biochamber"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["assembling-machine"]["biovat"].effect_receiver = data.raw["assembling-machine"]["biovat"].effect_receiver or {}
data.raw["assembling-machine"]["biovat"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["assembling-machine"]["planetaris-incubator"].effect_receiver = data.raw["assembling-machine"]["planetaris-incubator"].effect_receiver or {}
data.raw["assembling-machine"]["planetaris-incubator"].effect_receiver.quality_limits = {low = -1000, high = 1000}

data.raw["assembling-machine"]["centrifuge"].effect_receiver = data.raw["assembling-machine"]["centrifuge"].effect_receiver or {}
data.raw["assembling-machine"]["centrifuge"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["assembling-machine"]["cerys-fulgoran-cryogenic-plant"].effect_receiver = data.raw["assembling-machine"]["cerys-fulgoran-cryogenic-plant"].effect_receiver or {}
data.raw["assembling-machine"]["cerys-fulgoran-cryogenic-plant"].effect_receiver.quality_limits = {low = -1000, high = 1000}
data.raw["assembling-machine"]["cerys-fulgoran-crusher"].effect_receiver = data.raw["assembling-machine"]["cerys-fulgoran-crusher"].effect_receiver or {}
data.raw["assembling-machine"]["cerys-fulgoran-crusher"].effect_receiver.quality_limits = {low = -1000, high = 1000}