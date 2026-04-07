local keys = require("attr.keys")

---@alias AttrNumberMap table<string, number>
---@alias StateNumberMap table<string, number>

---@class EntityAttrComponentOptions
---@field attrs? AttrNumberMap
---@field state? StateNumberMap

---@class EntityAttrComponent
---@field attrs AttrNumberMap
---@field state StateNumberMap
local EntityAttrComponent = {}
EntityAttrComponent.__index = EntityAttrComponent

---@param options? EntityAttrComponentOptions
---@return EntityAttrComponent
function EntityAttrComponent.new(options)
    local o = options or {}
    return setmetatable({
        attrs = o.attrs or {},
        state = o.state or {
            [keys.state.life] = 100,
            [keys.state.max_life] = 100,
            [keys.state.mana] = 0,
            [keys.state.max_mana] = 0,
        },
    }, EntityAttrComponent)
end

---@param name string
---@param default? number
---@return number
function EntityAttrComponent:get_attr(name, default)
    local v = self.attrs[name]
    if v == nil then
        return default or 0
    end
    return v
end

---@param name string
---@param value number
function EntityAttrComponent:set_attr(name, value)
    self.attrs[name] = value
end

---@param name string
---@param default? number
---@return number
function EntityAttrComponent:get_state(name, default)
    local v = self.state[name]
    if v == nil then
        return default or 0
    end
    return v
end

---@param name string
---@param value number
function EntityAttrComponent:set_state(name, value)
    self.state[name] = value
end

---@return boolean
function EntityAttrComponent:is_alive()
    return self:get_state(keys.state.life, 0) > 0
end

return EntityAttrComponent
