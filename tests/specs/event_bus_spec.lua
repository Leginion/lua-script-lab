local T = require("tests.testlib")
local MessageDispatcher = require("event.message_dispatcher")

T.test("event_bus: publish passes payload to subscribers", function()
    local bus = MessageDispatcher.new()
    local received

    bus:subscribe("tick", function(a, b, c)
        received = { a, b, c }
    end)

    bus:publish("tick", 1, "x", true)
    T.assert_equal(received, { 1, "x", true })
end)

T.test("event_bus: publish binds target as first callback argument", function()
    local bus = MessageDispatcher.new()
    local panel = { value = 0 }

    local function on_score_changed(self, score)
        self.value = score
    end

    bus:subscribe("score_changed", on_score_changed, panel)
    bus:publish("score_changed", 1500)

    T.assert_equal(panel.value, 1500)
end)

T.test("event_bus: returned unsubscribe function removes listener", function()
    local bus = MessageDispatcher.new()
    local count = 0

    local cancel = bus:subscribe("evt", function()
        count = count + 1
    end)

    cancel()
    bus:publish("evt")
    T.assert_equal(count, 0)
end)

T.test("event_bus: explicit unsubscribe removes matching callback and target only", function()
    local bus = MessageDispatcher.new()
    local count_a = 0
    local count_b = 0
    local target_a = {}
    local target_b = {}

    local function callback(self)
        if self == target_a then
            count_a = count_a + 1
        elseif self == target_b then
            count_b = count_b + 1
        end
    end

    bus:subscribe("evt", callback, target_a)
    bus:subscribe("evt", callback, target_b)
    bus:unsubscribe("evt", callback, target_a)
    bus:publish("evt")

    T.assert_equal(count_a, 0)
    T.assert_equal(count_b, 1)
end)

T.test("event_bus: publish is stable when listeners mutate subscription list", function()
    local bus = MessageDispatcher.new()
    local order = {}
    local second

    local function first()
        table.insert(order, "first")
        bus:unsubscribe("evt", second)
    end

    second = function()
        table.insert(order, "second")
    end

    bus:subscribe("evt", first)
    bus:subscribe("evt", second)

    bus:publish("evt")
    bus:publish("evt")

    T.assert_equal(order, { "first", "second", "first" })
end)

T.test("event_bus: clear and listener count helpers work", function()
    local bus = MessageDispatcher.new()
    local noop = function() end

    bus:subscribe("evt", noop)
    T.assert_equal(bus:get_listener_count("evt"), 1)
    T.assert_equal(bus:getListenerCount("evt"), 1)
    T.assert_equal(bus:has_listeners("evt"), true)
    T.assert_equal(bus:hasListeners("evt"), true)

    bus:clear()
    T.assert_equal(bus:get_listener_count("evt"), 0)
    T.assert_equal(bus:has_listeners("evt"), false)
end)

T.test("event_bus: subscribe validates event type and callback", function()
    local bus = MessageDispatcher.new()

    local ok_type, err_type = pcall(function()
        bus:subscribe(123, function() end)
    end)
    T.assert_equal(ok_type, false)
    T.assert_equal(type(err_type), "string")
    T.assert_equal(err_type:find("event_type must be a string") ~= nil, true)

    local ok_callback, err_callback = pcall(function()
        bus:subscribe("evt", "not_function")
    end)
    T.assert_equal(ok_callback, false)
    T.assert_equal(type(err_callback), "string")
    T.assert_equal(err_callback:find("callback must be a function") ~= nil, true)
end)
