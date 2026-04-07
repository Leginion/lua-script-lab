local json = require("tests.lib.json")

---@class JsonReporter: RunnerReporter
local M = {}
M.__index = M

---@return JsonReporter
function M.new()
    return setmetatable({}, M)
end

---@param summary RunnerSummary
---@param results RunnerTestResult[]
function M:on_run_end(summary, results)
    local output = {
        summary = summary,
        tests = {},
    }

    for _, result in ipairs(results) do
        output.tests[#output.tests + 1] = {
            index = result.index,
            name = result.name,
            ok = result.ok,
            duration_ms = result.duration_ms,
            error = result.error,
        }
    end

    print(json.encode(output))
end

return M
