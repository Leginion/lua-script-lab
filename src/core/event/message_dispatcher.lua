---@class MessageListener
---@field callback fun(...): any
---@field target any

---@class MessageDispatcher
---@field listeners table<string, MessageListener[]>
local MessageDispatcher = {}
MessageDispatcher.__index = MessageDispatcher

---@return MessageDispatcher
function MessageDispatcher.new()
    local self = setmetatable({}, MessageDispatcher)
    self.listeners = {}
    return self
end

---Subscribe to an event.
---@param event_type string
---@param callback fun(...): any
---@param target? any
---@return fun(): nil unsubscribe
function MessageDispatcher:subscribe(event_type, callback, target)
    if type(event_type) ~= "string" then
        error("event_type must be a string")
    end

    if type(callback) ~= "function" then
        error("callback must be a function")
    end

    if not self.listeners[event_type] then
        self.listeners[event_type] = {}
    end

    local listener = {
        callback = callback,
        target = target,
    }

    table.insert(self.listeners[event_type], listener)

    return function()
        self:unsubscribe(event_type, callback, target)
    end
end

---Unsubscribe listeners that match callback and target.
---@param event_type string
---@param callback fun(...): any
---@param target? any
function MessageDispatcher:unsubscribe(event_type, callback, target)
    local event_listeners = self.listeners[event_type]
    if not event_listeners then
        return
    end

    for i = #event_listeners, 1, -1 do
        local listener = event_listeners[i]
        if listener.callback == callback and listener.target == target then
            table.remove(event_listeners, i)
        end
    end

    if #event_listeners == 0 then
        self.listeners[event_type] = nil
    end
end

---Publish an event to all listeners.
---@param event_type string
---@param ... any
function MessageDispatcher:publish(event_type, ...)
    local event_listeners = self.listeners[event_type]
    if not event_listeners then
        return
    end

    local listeners_copy = {}
    for i, listener in ipairs(event_listeners) do
        listeners_copy[i] = listener
    end

    for _, listener in ipairs(listeners_copy) do
        if listener.target then
            listener.callback(listener.target, ...)
        else
            listener.callback(...)
        end
    end
end

---Clear all listeners.
function MessageDispatcher:clear()
    self.listeners = {}
end

---@param event_type string
---@return integer
function MessageDispatcher:get_listener_count(event_type)
    local event_listeners = self.listeners[event_type]
    return event_listeners and #event_listeners or 0
end

---@param event_type string
---@return integer
function MessageDispatcher:getListenerCount(event_type)
    return self:get_listener_count(event_type)
end

---@param event_type string
---@return boolean
function MessageDispatcher:has_listeners(event_type)
    return self:get_listener_count(event_type) > 0
end

---@param event_type string
---@return boolean
function MessageDispatcher:hasListeners(event_type)
    return self:has_listeners(event_type)
end

return MessageDispatcher
