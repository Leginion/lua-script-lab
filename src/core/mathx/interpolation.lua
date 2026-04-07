local validate = require("mathx.validate")

---@class MathxInterpolationModule
local M = {}

---Linear interpolation.
---@param a number
---@param b number
---@param t number
---@return number
function M.lerp(a, b, t)
    validate.ensure_number("a", a)
    validate.ensure_number("b", b)
    validate.ensure_number("t", t)
    return a + (b - a) * t
end

---@param t number
---@param p0 number
---@param p1 number
---@param p2 number
---@return number
function M.quadratic_bezier(t, p0, p1, p2)
    validate.ensure_number("t", t)
    validate.ensure_number("p0", p0)
    validate.ensure_number("p1", p1)
    validate.ensure_number("p2", p2)

    local u = 1 - t
    return u * u * p0 + 2 * u * t * p1 + t * t * p2
end

---@param t number
---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@return number
function M.cubic_bezier(t, p0, p1, p2, p3)
    validate.ensure_number("t", t)
    validate.ensure_number("p0", p0)
    validate.ensure_number("p1", p1)
    validate.ensure_number("p2", p2)
    validate.ensure_number("p3", p3)

    local u = 1 - t
    local uu = u * u
    local tt = t * t
    return uu * u * p0 + 3 * uu * t * p1 + 3 * u * tt * p2 + tt * t * p3
end

---Evaluate Bezier curve with De Casteljau algorithm.
---@param t number
---@param points number[]
---@return number
function M.bezier(t, points)
    validate.ensure_number("t", t)
    if type(points) ~= "table" then
        error("points must be an array table")
    end
    if #points < 2 then
        error("points length must be >= 2")
    end

    local tmp = {}
    for i = 1, #points do
        validate.ensure_number("points[" .. i .. "]", points[i])
        tmp[i] = points[i]
    end

    for level = #tmp - 1, 1, -1 do
        for i = 1, level do
            tmp[i] = M.lerp(tmp[i], tmp[i + 1], t)
        end
    end
    return tmp[1]
end

return M
