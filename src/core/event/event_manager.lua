---@class EMErrorRecord
---@field name string
---@field message string
---@field traceback string

---@class EMDebugOptions
---@field print_errors? boolean
---@field collect_errors? boolean
---@field error_reporter? fun(record: EMErrorRecord)
---@field clear_error_reporter? boolean
---@field reset_error_logs? boolean

---@class EventManager
local EM = {}

---@type table<string, table<integer, fun(...): any>>
local events = {}

---@type EMErrorRecord[]
local error_logs = {}

local DEFAULT_DEBUG_OPTIONS = {
    print_errors = true,
    collect_errors = false,
    error_reporter = nil,
}

---@type EMDebugOptions
local debug_options = {
    print_errors = DEFAULT_DEBUG_OPTIONS.print_errors,
    collect_errors = DEFAULT_DEBUG_OPTIONS.collect_errors,
    error_reporter = DEFAULT_DEBUG_OPTIONS.error_reporter,
}

---@param record EMErrorRecord
---@return EMErrorRecord
local function clone_error_record(record)
    return {
        name = record.name,
        message = record.message,
        traceback = record.traceback,
    }
end

---@param name string
---@param msg any
local function report_error(name, msg)
    local record = {
        name = name,
        message = tostring(msg),
        traceback = debug.traceback(),
    }

    if debug_options.collect_errors then
        table.insert(error_logs, clone_error_record(record))
    end

    if debug_options.error_reporter then
        local ok, reporter_err = pcall(debug_options.error_reporter, clone_error_record(record))
        if not ok and debug_options.print_errors then
            print("EM DebugReporter Error:")
            print(tostring(reporter_err))
        end
    end

    if debug_options.print_errors then
        print("EM Error! - name: ", name)
        print(record.message)
        print("")
        print(record.traceback)
    end
end

---@param opts? EMDebugOptions
function EM:set_debug_options(opts)
    opts = opts or {}

    if opts.print_errors ~= nil then
        debug_options.print_errors = not not opts.print_errors
    end

    if opts.collect_errors ~= nil then
        debug_options.collect_errors = not not opts.collect_errors
    end

    if opts.clear_error_reporter then
        debug_options.error_reporter = nil
    end

    if opts.error_reporter ~= nil then
        if type(opts.error_reporter) ~= "function" then
            error("error_reporter must be a function")
        end
        debug_options.error_reporter = opts.error_reporter
    end

    if opts.reset_error_logs then
        self:clear_error_logs()
    end
end

function EM:reset_debug_options()
    debug_options.print_errors = DEFAULT_DEBUG_OPTIONS.print_errors
    debug_options.collect_errors = DEFAULT_DEBUG_OPTIONS.collect_errors
    debug_options.error_reporter = DEFAULT_DEBUG_OPTIONS.error_reporter
    self:clear_error_logs()
end

---@return EMErrorRecord[]
function EM:get_error_logs()
    local copy = {}
    for i, item in ipairs(error_logs) do
        copy[i] = clone_error_record(item)
    end
    return copy
end

function EM:clear_error_logs()
    error_logs = {}
end

---@param name string
---@param handler fun(...): any
function EM:register(name, handler)
    if not events[name] then
        events[name] = {}
    end

    events[name][1] = handler
end

---@param name string
---@param handler fun(...): any
---@return fun(): nil
function EM:register_multiple(name, handler)
    if not events[name] then
        events[name] = {}
    end
    table.insert(events[name], handler)

    return function()
        EM:unregister(name, handler)
    end
end

---@param name string
---@param handler fun(...): any
function EM:unregister(name, handler)
    if not events[name] then
        return
    end

    for i = #events[name], 1, -1 do
        if events[name][i] == handler then
            table.remove(events[name], i)
        end
    end
end

---@param name string
---@param ... any
---@return any
function EM:trigger(name, ...)
    local handlers = events[name]
    if not handlers then
        return nil
    end

    for _, handler in ipairs(handlers) do
        local success, result = xpcall(handler, function(msg)
            report_error(name, msg)
        end, ...)

        if success and result ~= nil then
            return result
        end
    end

    return nil
end

---@param name string
function EM:clear(name)
    events[name] = nil
end

function EM:clear_all()
    events = {}
end

---@param name string
---@return integer
function EM:count(name)
    return events[name] and #events[name] or 0
end

return EM
