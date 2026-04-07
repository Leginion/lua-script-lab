local reporter_factory = require("tests.reporters")

---@class RunnerReporter
---@field on_run_start? fun(self: RunnerReporter, info: RunnerStartInfo)
---@field on_test_end? fun(self: RunnerReporter, result: RunnerTestResult)
---@field on_run_end? fun(self: RunnerReporter, summary: RunnerSummary, results: RunnerTestResult[])

---@class RunnerStartInfo
---@field total integer
---@field reporter string
---@field fail_fast boolean

---@class RunnerTestResult
---@field index integer
---@field name string
---@field ok boolean
---@field error string|nil
---@field duration_ms number

---@class RunnerSummary
---@field total integer
---@field passed integer
---@field failed integer
---@field duration_ms number
---@field reporter string
---@field fail_fast boolean

---@class RunnerOptions
---@field reporter? RunnerReporter
---@field reporter_name? string
---@field fail_fast? boolean
---@field exit_on_fail? boolean

---@class TestRunner
local M = {}

---@param name string
---@return boolean
local function env_true(name)
    local v = os.getenv(name)
    if not v then
        return false
    end
    v = string.lower(v)
    return v == "1" or v == "true" or v == "yes" or v == "on"
end

---@param tests TestCase[]
---@param opts? RunnerOptions
---@return RunnerSummary
---@return RunnerTestResult[]
function M.run(tests, opts)
    opts = opts or {}
    local reporter = opts.reporter
    local reporter_name = opts.reporter_name
    if not reporter then
        reporter, reporter_name = reporter_factory.create(opts.reporter_name or os.getenv("TEST_REPORTER"))
    end

    local fail_fast = opts.fail_fast
    if fail_fast == nil then
        fail_fast = env_true("TEST_FAIL_FAST")
    end

    local exit_on_fail = opts.exit_on_fail
    if exit_on_fail == nil then
        exit_on_fail = true
    end

    local suite_start = os.clock()
    local passed = 0
    local failed = 0
    local results = {}

    if reporter.on_run_start then
        reporter:on_run_start({
            total = #tests,
            reporter = reporter_name,
            fail_fast = fail_fast,
        })
    end

    for i, t in ipairs(tests) do
        local started = os.clock()
        local ok, err = xpcall(t.fn, debug.traceback)
        local duration_ms = (os.clock() - started) * 1000

        ---@type RunnerTestResult
        local result = {
            index = i,
            name = t.name,
            ok = ok,
            error = ok and nil or err,
            duration_ms = duration_ms,
        }

        if ok then
            passed = passed + 1
        else
            failed = failed + 1
        end

        results[#results + 1] = result

        if reporter.on_test_end then
            reporter:on_test_end(result)
        end

        if fail_fast and not ok then
            break
        end
    end

    ---@type RunnerSummary
    local summary = {
        total = #results,
        passed = passed,
        failed = failed,
        duration_ms = (os.clock() - suite_start) * 1000,
        reporter = reporter_name,
        fail_fast = fail_fast,
    }

    if reporter.on_run_end then
        reporter:on_run_end(summary, results)
    end

    if failed > 0 and exit_on_fail then
        os.exit(1)
    end

    return summary, results
end

return M
