---@class AttrFormulasModule
local M = {}

---Linear formula: `a + atk * b`.
---@param atk number
---@param a number
---@param b number
---@return number
function M.ks_dfp_A(atk, a, b)
    return a + atk * b
end

---Linear formula with key contribution: `a + atk * b + key_value * c`.
---@param atk number
---@param a number
---@param b number
---@param key_value number
---@param c number
---@return number
function M.ks_dfp_B(atk, a, b, key_value, c)
    return a + atk * b + key_value * c
end

---Formula with final scalar: `(a + atk * b + key_value * c) * d`.
---@param atk number
---@param a number
---@param b number
---@param key_value number
---@param c number
---@param d number
---@return number
function M.ks_dfp_C(atk, a, b, key_value, c, d)
    return (a + atk * b + key_value * c) * d
end

---Armor to reduction ratio.
---@param armor number
---@return number
function M.armor_reduction_rate(armor)
    return 1 - (1 / (armor * 0.01 + 1))
end

return M
