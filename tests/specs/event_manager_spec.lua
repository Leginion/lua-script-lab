local T = require("tests.testlib")
local EM = require("event.event_manager")

---@return nil
local function reset_em_state()
    EM:clear_all()
    EM:reset_debug_options()
end

T.test("event_manager: register and trigger basic flow", function()
    reset_em_state()

    EM:register("logic_tick", function(delta)
        return delta * 2
    end)

    local result = EM:trigger("logic_tick", 0.5)
    T.assert_near(result, 1.0, 1e-9)
    T.assert_equal(EM:count("logic_tick"), 1)
end)

T.test("event_manager: register overrides first listener for same event", function()
    reset_em_state()
    local called = {}

    EM:register("evt", function()
        table.insert(called, "old")
    end)
    EM:register("evt", function()
        table.insert(called, "new")
    end)

    EM:trigger("evt")
    T.assert_equal(called, { "new" })
    T.assert_equal(EM:count("evt"), 1)
end)

T.test("event_manager: register_multiple appends listeners and returns unregister", function()
    reset_em_state()
    local called = 0

    local cancel = EM:register_multiple("evt", function()
        called = called + 1
    end)

    EM:trigger("evt")
    T.assert_equal(called, 1)
    T.assert_equal(EM:count("evt"), 1)

    cancel()
    EM:trigger("evt")
    T.assert_equal(called, 1)
    T.assert_equal(EM:count("evt"), 0)
end)

T.test("event_manager: unregister removes all matching handlers", function()
    reset_em_state()
    local called = 0

    local function handler()
        called = called + 1
    end

    EM:register_multiple("evt", handler)
    EM:register_multiple("evt", handler)
    T.assert_equal(EM:count("evt"), 2)

    EM:unregister("evt", handler)
    EM:trigger("evt")
    T.assert_equal(called, 0)
    T.assert_equal(EM:count("evt"), 0)
end)

T.test("event_manager: trigger returns first non-nil result", function()
    reset_em_state()
    local call_order = {}

    EM:register_multiple("evt", function()
        table.insert(call_order, "first")
        return nil
    end)
    EM:register_multiple("evt", function()
        table.insert(call_order, "second")
        return "ok"
    end)
    EM:register_multiple("evt", function()
        table.insert(call_order, "third")
        return "should_not_run"
    end)

    local result = EM:trigger("evt")
    T.assert_equal(result, "ok")
    T.assert_equal(call_order, { "first", "second" })
end)

T.test("event_manager: trigger continues when a handler throws", function()
    reset_em_state()
    local called_next = false

    EM:set_debug_options({
        print_errors = false,
        collect_errors = true,
        reset_error_logs = true,
    })

    EM:register_multiple("evt", function()
        error("boom")
    end)
    EM:register_multiple("evt", function(v)
        called_next = true
        return v
    end)

    local result = EM:trigger("evt", 42)
    T.assert_equal(called_next, true)
    T.assert_equal(result, 42)

    local logs = EM:get_error_logs()
    T.assert_equal(#logs, 1)
    T.assert_equal(logs[1].name, "evt")
    T.assert_equal(logs[1].message:find("boom") ~= nil, true)
    T.assert_equal(type(logs[1].traceback), "string")
end)

T.test("event_manager: clear and clear_all remove handlers", function()
    reset_em_state()

    EM:register_multiple("a", function() end)
    EM:register_multiple("b", function() end)
    T.assert_equal(EM:count("a"), 1)
    T.assert_equal(EM:count("b"), 1)

    EM:clear("a")
    T.assert_equal(EM:count("a"), 0)
    T.assert_equal(EM:count("b"), 1)

    EM:clear_all()
    T.assert_equal(EM:count("a"), 0)
    T.assert_equal(EM:count("b"), 0)
end)

T.test("event_manager: error reporter receives error record", function()
    reset_em_state()
    local seen

    EM:set_debug_options({
        print_errors = false,
        error_reporter = function(record)
            seen = record
        end,
    })

    EM:register_multiple("evt", function()
        error("report me")
    end)

    EM:trigger("evt")
    T.assert_equal(type(seen), "table")
    T.assert_equal(seen.name, "evt")
    T.assert_equal(seen.message:find("report me") ~= nil, true)
    T.assert_equal(type(seen.traceback), "string")
end)

T.test("event_manager: set_debug_options validates reporter type", function()
    reset_em_state()

    local ok, err = pcall(function()
        EM:set_debug_options({ error_reporter = "invalid" })
    end)

    T.assert_equal(ok, false)
    T.assert_equal(type(err), "string")
    T.assert_equal(err:find("error_reporter must be a function") ~= nil, true)
end)
