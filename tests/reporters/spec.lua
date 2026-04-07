---@class SpecReporter: RunnerReporter
local M = {}
M.__index = M

---@return SpecReporter
function M.new()
    return setmetatable({}, M)
end

---@param result RunnerTestResult
function M:on_test_end(result)
    local duration = string.format("%.2fms", result.duration_ms)
    if result.ok then
        print(string.format("[PASS] %s (%s)", result.name, duration))
    else
        print(string.format("[FAIL] %s (%s)", result.name, duration))
        print(result.error)
    end
end

---@param summary RunnerSummary
function M:on_run_end(summary)
    print("")
    print(string.format(
        "Summary: total=%d passed=%d failed=%d duration=%.2fms",
        summary.total,
        summary.passed,
        summary.failed,
        summary.duration_ms
    ))
end

return M
