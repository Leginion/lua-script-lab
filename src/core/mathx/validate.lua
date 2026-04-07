---@class MathxValidateModule
local M = {}

---@param name string
---@param value any
function M.ensure_number(name, value)
    if type(value) ~= "number" then
        error(name .. " must be a number")
    end
end

---@param name string
---@param value any
function M.ensure_positive_integer(name, value)
    M.ensure_number(name, value)
    if value < 1 or value % 1 ~= 0 then
        error(name .. " must be a positive integer")
    end
end

return M
