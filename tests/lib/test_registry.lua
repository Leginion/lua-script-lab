---@class TestCase
---@field name string
---@field fn fun()

---@class TestRegistry
---@field tests TestCase[]
local M = {
    tests = {},
}

---@param name string
---@param fn fun()
function M.add(name, fn)
    table.insert(M.tests, { name = name, fn = fn })
end

function M.clear()
    for i = #M.tests, 1, -1 do
        M.tests[i] = nil
    end
end

return M
