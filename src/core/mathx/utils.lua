local displacement = require("mathx.displacement")
local interpolation = require("mathx.interpolation")
local geometry = require("mathx.geometry")
local random_weighted = require("mathx.random_weighted")
local weighted_pool = require("mathx.weighted_pool")

---@class MathxUtilsModule
---@field equidistant_displacement fun(index: integer, spacing: number, origin?: number): number
---@field centered_equidistant_displacement fun(index: integer, count: integer, spacing: number, center?: number): number
---@field lerp fun(a: number, b: number, t: number): number
---@field quadratic_bezier fun(t: number, p0: number, p1: number, p2: number): number
---@field cubic_bezier fun(t: number, p0: number, p1: number, p2: number, p3: number): number
---@field bezier fun(t: number, points: number[]): number
---@field polar_to_cartesian fun(radius: number, angle_rad: number, origin_x?: number, origin_y?: number): number, number
---@field cartesian_to_polar fun(x: number, y: number, origin_x?: number, origin_y?: number): number, number
---@field deg_to_rad fun(deg: number): number
---@field rad_to_deg fun(rad: number): number
---@field clamp fun(value: number, min_value: number, max_value: number): number
---@field weighted_random_index fun(weights: number[], rng?: fun(): number): integer
---@field weighted_random fun(items: WeightedItem[], rng?: fun(): number): any, integer, WeightedItem
---@field new_weighted_pool fun(items?: WeightedItem[]): MathxWeightedPool
---@field WeightedPool MathxWeightedPool

---@type MathxUtilsModule
local M = {
    equidistant_displacement = displacement.equidistant_displacement,
    centered_equidistant_displacement = displacement.centered_equidistant_displacement,

    lerp = interpolation.lerp,
    quadratic_bezier = interpolation.quadratic_bezier,
    cubic_bezier = interpolation.cubic_bezier,
    bezier = interpolation.bezier,

    polar_to_cartesian = geometry.polar_to_cartesian,
    cartesian_to_polar = geometry.cartesian_to_polar,
    deg_to_rad = geometry.deg_to_rad,
    rad_to_deg = geometry.rad_to_deg,
    clamp = geometry.clamp,

    weighted_random_index = random_weighted.weighted_random_index,
    weighted_random = random_weighted.weighted_random,

    new_weighted_pool = weighted_pool.new_weighted_pool,
    WeightedPool = weighted_pool.WeightedPool,
}

return M
