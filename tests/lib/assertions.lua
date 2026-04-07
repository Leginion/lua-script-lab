---@class TestAssertions
local M = {}

---@param a any
---@param b any
---@return boolean
local function deep_equal(a, b)
    if type(a) ~= type(b) then
        return false
    end
    if type(a) ~= "table" then
        return a == b
    end

    for k, v in pairs(a) do
        if not deep_equal(v, b[k]) then
            return false
        end
    end
    for k, v in pairs(b) do
        if not deep_equal(v, a[k]) then
            return false
        end
    end
    return true
end

---@param actual any
---@param expected any
---@param msg? string
function M.assert_equal(actual, expected, msg)
    if not deep_equal(actual, expected) then
        error((msg or "assert_equal failed") .. " | actual=" .. tostring(actual) .. " expected=" .. tostring(expected), 2)
    end
end

---@param actual number
---@param expected number
---@param eps? number
---@param msg? string
function M.assert_near(actual, expected, eps, msg)
    local diff = math.abs(actual - expected)
    if diff > (eps or 1e-6) then
        error((msg or "assert_near failed") .. string.format(" | actual=%.10f expected=%.10f diff=%.10f", actual, expected, diff), 2)
    end
end

return M
