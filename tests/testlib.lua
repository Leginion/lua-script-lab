local assertions = require("tests.lib.assertions")
local registry = require("tests.lib.test_registry")
local runner = require("tests.lib.test_runner")
local reporters = require("tests.reporters")

---@class Testlib
---@field tests TestCase[]
---@field _reporter? RunnerReporter
---@field _reporter_name? string
local M = {
    tests = registry.tests,
}

---@param name string
---@param fn fun()
function M.test(name, fn)
    registry.add(name, fn)
end

---@param actual any
---@param expected any
---@param msg? string
function M.assert_equal(actual, expected, msg)
    return assertions.assert_equal(actual, expected, msg)
end

---@param actual number
---@param expected number
---@param eps? number
---@param msg? string
function M.assert_near(actual, expected, eps, msg)
    return assertions.assert_near(actual, expected, eps, msg)
end

---@param name_or_instance string|RunnerReporter
function M.set_reporter(name_or_instance)
    if type(name_or_instance) == "string" then
        local reporter, reporter_name = reporters.create(name_or_instance)
        M._reporter = reporter
        M._reporter_name = reporter_name
        return
    end

    M._reporter = name_or_instance
    M._reporter_name = "custom"
end

---@param opts? RunnerOptions
---@return RunnerSummary
---@return RunnerTestResult[]
function M.run(opts)
    opts = opts or {}
    if M._reporter and not opts.reporter then
        opts.reporter = M._reporter
        opts.reporter_name = M._reporter_name
    end

    return runner.run(registry.tests, opts)
end

return M
