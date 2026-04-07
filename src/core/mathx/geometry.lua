local validate = require("mathx.validate")

---@class MathxGeometryModule
local M = {}

---Convert polar coordinate to cartesian coordinate.
---@param radius number
---@param angle_rad number
---@param origin_x? number
---@param origin_y? number
---@return number x
---@return number y
function M.polar_to_cartesian(radius, angle_rad, origin_x, origin_y)
    validate.ensure_number("radius", radius)
    validate.ensure_number("angle_rad", angle_rad)

    origin_x = origin_x or 0
    origin_y = origin_y or 0
    validate.ensure_number("origin_x", origin_x)
    validate.ensure_number("origin_y", origin_y)

    return origin_x + radius * math.cos(angle_rad), origin_y + radius * math.sin(angle_rad)
end

---Convert cartesian coordinate to polar coordinate.
---@param x number
---@param y number
---@param origin_x? number
---@param origin_y? number
---@return number radius
---@return number angle_rad
function M.cartesian_to_polar(x, y, origin_x, origin_y)
    validate.ensure_number("x", x)
    validate.ensure_number("y", y)

    origin_x = origin_x or 0
    origin_y = origin_y or 0
    validate.ensure_number("origin_x", origin_x)
    validate.ensure_number("origin_y", origin_y)

    local dx = x - origin_x
    local dy = y - origin_y
    local radius = math.sqrt(dx * dx + dy * dy)
    local angle_rad = math.atan(dy, dx)
    return radius, angle_rad
end

---@param deg number
---@return number
function M.deg_to_rad(deg)
    validate.ensure_number("deg", deg)
    return deg * math.pi / 180
end

---@param rad number
---@return number
function M.rad_to_deg(rad)
    validate.ensure_number("rad", rad)
    return rad * 180 / math.pi
end

---@param value number
---@param min_value number
---@param max_value number
---@return number
function M.clamp(value, min_value, max_value)
    validate.ensure_number("value", value)
    validate.ensure_number("min_value", min_value)
    validate.ensure_number("max_value", max_value)

    if min_value > max_value then
        min_value, max_value = max_value, min_value
    end
    if value < min_value then
        return min_value
    end
    if value > max_value then
        return max_value
    end
    return value
end

return M
