local validate = require("mathx.validate")
local random_weighted = require("mathx.random_weighted")

---@class WeightedItem
---@field value any
---@field weight number

---@class MathxWeightedPool
---@field items WeightedItem[]
local WeightedPool = {}
WeightedPool.__index = WeightedPool

---@class MathxWeightedPoolModule
---@field WeightedPool MathxWeightedPool
local M = {}

---@param items? WeightedItem[]
---@return MathxWeightedPool
function WeightedPool.new(items)
    local self = setmetatable({ items = {} }, WeightedPool)

    if items then
        if type(items) ~= "table" then
            error("items must be an array table")
        end
        for i, item in ipairs(items) do
            if type(item) ~= "table" then
                error("item at index " .. i .. " must be a table")
            end
            self:add(item.value, item.weight)
        end
    end

    return self
end

---@param value any
---@param weight number
function WeightedPool:add(value, weight)
    validate.ensure_number("weight", weight)
    if weight < 0 then
        error("weight must be >= 0")
    end
    table.insert(self.items, { value = value, weight = weight })
end

---@return integer
function WeightedPool:size()
    return #self.items
end

---@return number
function WeightedPool:total_weight()
    local total = 0
    for _, item in ipairs(self.items) do
        total = total + item.weight
    end
    return total
end

---@param rng? fun(): number
---@return any value
---@return integer index
---@return WeightedItem item
function WeightedPool:pick(rng)
    if #self.items == 0 then
        error("pool is empty")
    end

    local value, index, item = random_weighted.weighted_random(self.items, rng)
    return value, index, item
end

---@param rng? fun(): number
---@return any value
---@return integer index
---@return WeightedItem item
function WeightedPool:pick_and_remove(rng)
    local value, index, item = self:pick(rng)
    table.remove(self.items, index)
    return value, index, item
end

function WeightedPool:clear()
    self.items = {}
end

---@param items? WeightedItem[]
---@return MathxWeightedPool
function M.new_weighted_pool(items)
    return WeightedPool.new(items)
end

M.WeightedPool = WeightedPool

return M
