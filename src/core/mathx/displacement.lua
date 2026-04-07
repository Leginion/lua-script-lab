local validate = require("mathx.validate")

---@class MathxDisplacementModule
local M = {}

---Compute offset on an arithmetic progression from origin.
---@param index integer
---@param spacing number
---@param origin? number
---@return number
function M.equidistant_displacement(index, spacing, origin)
    validate.ensure_positive_integer("index", index)
    validate.ensure_number("spacing", spacing)

    origin = origin or 0
    validate.ensure_number("origin", origin)

    return origin + (index - 1) * spacing
end

---Compute centered arithmetic progression value.
---@param index integer
---@param count integer
---@param spacing number
---@param center? number
---@return number
function M.centered_equidistant_displacement(index, count, spacing, center)
    validate.ensure_positive_integer("index", index)
    validate.ensure_positive_integer("count", count)
    validate.ensure_number("spacing", spacing)

    center = center or 0
    validate.ensure_number("center", center)

    if index > count then
        error("index must be <= count")
    end

    return center + (index - (count + 1) / 2) * spacing
end

return M
