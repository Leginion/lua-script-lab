---@class JsonEncodeModule
local M = {}

---@param s string
---@return string
local function escape_string(s)
    s = s:gsub("\\", "\\\\")
    s = s:gsub("\"", "\\\"")
    s = s:gsub("\b", "\\b")
    s = s:gsub("\f", "\\f")
    s = s:gsub("\n", "\\n")
    s = s:gsub("\r", "\\r")
    s = s:gsub("\t", "\\t")
    return s
end

---@param t table
---@return boolean
local function is_array(t)
    local count = 0
    for k, _ in pairs(t) do
        if type(k) ~= "number" or k < 1 or k % 1 ~= 0 then
            return false
        end
        count = count + 1
    end
    for i = 1, count do
        if t[i] == nil then
            return false
        end
    end
    return true
end

---@param value any
---@return string
local function encode(value)
    local t = type(value)
    if t == "nil" then
        return "null"
    end
    if t == "boolean" then
        return value and "true" or "false"
    end
    if t == "number" then
        return tostring(value)
    end
    if t == "string" then
        return "\"" .. escape_string(value) .. "\""
    end
    if t == "table" then
        if is_array(value) then
            local out = {}
            for i = 1, #value do
                out[i] = encode(value[i])
            end
            return "[" .. table.concat(out, ",") .. "]"
        end

        local out = {}
        for k, v in pairs(value) do
            out[#out + 1] = encode(tostring(k)) .. ":" .. encode(v)
        end
        table.sort(out)
        return "{" .. table.concat(out, ",") .. "}"
    end

    error("unsupported json type: " .. t)
end

M.encode = encode
return M
