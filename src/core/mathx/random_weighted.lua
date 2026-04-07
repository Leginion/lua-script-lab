local validate = require("mathx.validate")

---@class WeightedItem
---@field value any
---@field weight number

---@class MathxRandomWeightedModule
local M = {}

local EPSILON = 1e-12

---@param roll number
---@return number
local function sanitize_roll(roll)
    validate.ensure_number("roll", roll)
    if roll < 0 then
        error("roll must be in [0, 1)")
    end
    if roll >= 1 then
        if roll <= 1 + EPSILON then
            return 1 - EPSILON
        end
        error("roll must be in [0, 1)")
    end
    return roll
end

---@param items WeightedItem[]
---@return number[]
function M.build_weights(items)
    if type(items) ~= "table" then
        error("items must be an array table")
    end

    local weights = {}
    for i, item in ipairs(items) do
        if type(item) ~= "table" then
            error("item at index " .. i .. " must be a table")
        end
        weights[i] = item.weight
    end
    return weights
end

---Pick index by weights.
---@param weights number[]
---@param rng? fun(): number
---@return integer
function M.weighted_random_index(weights, rng)
    if type(weights) ~= "table" then
        error("weights must be an array table")
    end
    if #weights == 0 then
        error("weights must not be empty")
    end

    local total = 0
    for i, w in ipairs(weights) do
        validate.ensure_number("weights[" .. i .. "]", w)
        if w < 0 then
            error("weights[" .. i .. "] must be >= 0")
        end
        total = total + w
    end
    if total <= 0 then
        error("weights total must be > 0")
    end

    local roll
    if rng then
        if type(rng) ~= "function" then
            error("rng must be a function")
        end
        roll = sanitize_roll(rng())
    else
        roll = sanitize_roll(math.random())
    end

    local target = roll * total
    local cumulative = 0
    for i, w in ipairs(weights) do
        cumulative = cumulative + w
        if target < cumulative then
            return i
        end
    end
    return #weights
end

---Pick weighted item value.
---@param items WeightedItem[]
---@param rng? fun(): number
---@return any value
---@return integer index
---@return WeightedItem item
function M.weighted_random(items, rng)
    local weights = M.build_weights(items)
    local index = M.weighted_random_index(weights, rng)
    local item = items[index]
    return item.value, index, item
end

return M
