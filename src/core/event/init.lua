---@class EventModule
---@field message_dispatcher MessageDispatcher
---@field event_manager EventManager

---@type EventModule
return {
    message_dispatcher = require("event.message_dispatcher"),
    event_manager = require("event.event_manager"),
}
