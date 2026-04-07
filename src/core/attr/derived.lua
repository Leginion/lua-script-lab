local keys = require("attr.keys")

---@class AttrDerivedModule
local M = {}

---@param v number
---@param min_v number
---@param max_v number
---@return number
local function clamp(v, min_v, max_v)
    if v < min_v then
        return min_v
    end
    if v > max_v then
        return max_v
    end
    return v
end

---Compute effective attack from base/bonus/rates.
---@param attrs AttrNumberMap
---@return number
function M.effective_attack(attrs)
    local base_attack = attrs[keys.attr.base_attack] or 0
    local bonus_attack = attrs[keys.attr.bonus_attack] or 0
    local attack_bonus_rate = attrs[keys.attr.attack_bonus_rate] or 0
    local attack_bonus_penalty = attrs[keys.attr.attack_bonus_penalty] or 0
    local attack_final_rate = attrs[keys.attr.attack_final_rate] or 0

    local local_bonus = attack_bonus_rate - attack_bonus_penalty
    return (base_attack + bonus_attack) * (1 + local_bonus) * (1 + attack_final_rate)
end

---Compute effective armor from base/equipment/rates.
---@param attrs AttrNumberMap
---@return number
function M.effective_armor(attrs)
    local base_armor = attrs[keys.attr.base_armor] or 0
    local equipment_armor = attrs[keys.attr.equipment_armor] or 0
    local armor_bonus_rate = attrs[keys.attr.armor_bonus_rate] or 0
    local armor_final_rate = attrs[keys.attr.armor_final_rate] or 0
    return (base_armor + equipment_armor) * (1 + armor_bonus_rate) * (1 + armor_final_rate)
end

---Clamp attack interval to engine lower bound.
---@param attrs AttrNumberMap
---@return number
function M.effective_attack_interval(attrs)
    local attack_interval = attrs[keys.attr.attack_interval] or 1.0
    return math.max(0.20, attack_interval)
end

---Convert cooldown reduction to final cooldown factor.
---@param attrs AttrNumberMap
---@return number
function M.effective_cooldown_factor(attrs)
    local cdr = attrs[keys.attr.cooldown_reduction] or 0
    cdr = clamp(cdr, 0, 4.0)
    return 1 / (1 + cdr)
end

return M
