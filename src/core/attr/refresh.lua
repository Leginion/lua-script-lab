local keys = require("attr.keys")

---@alias SnapshotMap table<string, number>

---@class RefreshEntityLike
---@field get_attr fun(self: RefreshEntityLike, name: string, default?: number): number
---@field get_state fun(self: RefreshEntityLike, name: string, default?: number): number
---@field set_state fun(self: RefreshEntityLike, name: string, value: number)
---@field is_alive fun(self: RefreshEntityLike): boolean

---@class RefreshModule
local M = {}

---@param x number
---@return integer
local function trunc(x)
    if x >= 0 then
        return math.floor(x)
    end
    return math.ceil(x)
end

---Calculate attribute snapshot used to refresh runtime state.
---@param entity RefreshEntityLike
---@return SnapshotMap
function M.calculate_snapshot(entity)
    local a = keys.attr
    local s = keys.state

    local mmp_base = entity:get_attr(a.mana_base)
    local mmp_bonus = entity:get_attr(a.mana_bonus)
    local atk_itv = entity:get_attr(a.attack_interval)
    local atk_rng_fin = entity:get_attr(a.attack_range_effective)
    local msp = entity:get_attr(a.move_speed)
    local msp_hero = entity:get_attr(a.hero_move_speed)

    local str_fin = trunc(entity:get_attr(a.str_final))
    local agi_fin = trunc(entity:get_attr(a.agi_final))
    local int_fin = trunc(entity:get_attr(a.int_final))

    local mhp_fin = trunc(entity:get_attr(a.hp_max_final))
    local mmp_fin = trunc(mmp_base * (1 + mmp_bonus))
    local atk_fin = trunc(entity:get_attr(a.attack_final))
    local def_fin = trunc(entity:get_attr(a.armor_effective))

    local atk_spd_fin = entity:get_attr(a.attack_speed_final)
    atk_itv = math.max(atk_itv, 0.20)

    local hp_old = entity:get_state(s.life, 0)
    local mhp_old = entity:get_state(s.max_life, 0)
    local mhp_new = mhp_fin
    local hp_new
    if mhp_old <= 0 then
        hp_new = mhp_new
    else
        hp_new = mhp_new * (hp_old / mhp_old)
    end

    return {
        [s.max_life] = mhp_fin,
        [s.max_mana] = mmp_fin,
        [s.life] = hp_new,
        [s.dice_num] = 1,
        [s.dice_side] = 1,
        [s.base_damage] = atk_fin - 1,
        [s.bonus_damage] = 0,
        [s.attack_interval] = atk_itv,
        [s.attack_speed] = atk_spd_fin,
        [s.attack_range] = atk_rng_fin,
        [s.acquire_range] = math.max(600, atk_rng_fin),
        [s.armor] = def_fin,
        [s.str] = str_fin,
        [s.agi] = agi_fin,
        [s.int] = int_fin,
        [s.move_speed] = msp + msp_hero,
    }
end

---Apply calculated snapshot to entity state.
---@param entity RefreshEntityLike
---@return SnapshotMap|nil snapshot
---@return string|nil err
function M.apply(entity)
    if not entity:is_alive() then
        return nil, "entity is dead"
    end

    local snapshot = M.calculate_snapshot(entity)
    for k, v in pairs(snapshot) do
        entity:set_state(k, v)
    end
    return snapshot
end

return M
