local SpecReporter = require("tests.reporters.spec")
local DotReporter = require("tests.reporters.dot")
local JsonReporter = require("tests.reporters.json")

---@alias ReporterName "spec"|"dot"|"json"

---@class ReporterFactory
local M = {}

---@param name any
---@return ReporterName
local function normalize_name(name)
    if type(name) ~= "string" or name == "" then
        return "spec"
    end
    local normalized = string.lower(name)
    if normalized == "dot" then
        return "dot"
    end
    if normalized == "json" then
        return "json"
    end
    return "spec"
end

---@param name? string
---@return RunnerReporter
---@return ReporterName
function M.create(name)
    local normalized = normalize_name(name)
    if normalized == "dot" then
        return DotReporter.new(), "dot"
    end
    if normalized == "json" then
        return JsonReporter.new(), "json"
    end
    return SpecReporter.new(), "spec"
end

---@return RunnerReporter
---@return ReporterName
function M.create_from_env()
    return M.create(os.getenv("TEST_REPORTER"))
end

return M
