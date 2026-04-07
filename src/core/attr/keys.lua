---@class AttrKeySet
---@field mana_base string
---@field mana_bonus string
---@field attack_speed_final string
---@field attack_interval string
---@field attack_range_effective string
---@field move_speed string
---@field hero_move_speed string
---@field str_final string
---@field agi_final string
---@field int_final string
---@field hp_max_final string
---@field attack_final string
---@field armor_effective string
---@field base_attack string
---@field bonus_attack string
---@field attack_bonus_rate string
---@field attack_bonus_penalty string
---@field attack_final_rate string
---@field base_armor string
---@field equipment_armor string
---@field armor_bonus_rate string
---@field armor_final_rate string
---@field cooldown_reduction string

---@class StateKeySet
---@field life string
---@field max_life string
---@field mana string
---@field max_mana string
---@field dice_num string
---@field dice_side string
---@field base_damage string
---@field bonus_damage string
---@field attack_interval string
---@field attack_speed string
---@field attack_range string
---@field acquire_range string
---@field armor string
---@field str string
---@field agi string
---@field int string
---@field move_speed string

---@class AttrKeysModule
---@field attr AttrKeySet
---@field state StateKeySet

---@type AttrKeysModule
local keys = {
    attr = {
        mana_base = "mana_base",
        mana_bonus = "mana_bonus",
        attack_speed_final = "attack_speed_final",
        attack_interval = "attack_interval",
        attack_range_effective = "attack_range_effective",
        move_speed = "move_speed",
        hero_move_speed = "hero_move_speed",
        str_final = "str_final",
        agi_final = "agi_final",
        int_final = "int_final",
        hp_max_final = "hp_max_final",
        attack_final = "attack_final",
        armor_effective = "armor_effective",

        base_attack = "base_attack",
        bonus_attack = "bonus_attack",
        attack_bonus_rate = "attack_bonus_rate",
        attack_bonus_penalty = "attack_bonus_penalty",
        attack_final_rate = "attack_final_rate",

        base_armor = "base_armor",
        equipment_armor = "equipment_armor",
        armor_bonus_rate = "armor_bonus_rate",
        armor_final_rate = "armor_final_rate",

        cooldown_reduction = "cooldown_reduction",
    },
    state = {
        life = "life",
        max_life = "max_life",
        mana = "mana",
        max_mana = "max_mana",
        dice_num = "dice_num",
        dice_side = "dice_side",
        base_damage = "base_damage",
        bonus_damage = "bonus_damage",
        attack_interval = "attack_interval",
        attack_speed = "attack_speed",
        attack_range = "attack_range",
        acquire_range = "acquire_range",
        armor = "armor",
        str = "str",
        agi = "agi",
        int = "int",
        move_speed = "move_speed",
    },
}

return keys
