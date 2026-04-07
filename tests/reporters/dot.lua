---@class DotReporter: RunnerReporter
---@field first_failure_emitted boolean
local M = {}
M.__index = M

---@return DotReporter
function M.new()
    return setmetatable({
        first_failure_emitted = false,
    }, M)
end

---@param result RunnerTestResult
function M:on_test_end(result)
    if result.ok then
        io.write(".")
        return
    end

    io.write("F")
    if not self.first_failure_emitted then
        io.write("\n")
        self.first_failure_emitted = true
    end
    print(string.format("[FAIL] %s", result.name))
    print(result.error)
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
