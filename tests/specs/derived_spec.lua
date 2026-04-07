local T = require("tests.testlib")
local derived = require("attr.derived")
local keys = require("attr.keys")

T.test("effective_attack combines base/bonus/rates", function()
    local a = keys.attr
    local attrs = {
        [a.base_attack] = 100,
        [a.bonus_attack] = 50,
        [a.attack_bonus_rate] = 0.2,
        [a.attack_bonus_penalty] = 0.1,
        [a.attack_final_rate] = 0.25,
    }
    local v = derived.effective_attack(attrs)
    T.assert_near(v, 206.25, 1e-9)
end)

T.test("effective_armor combines armor layers", function()
    local a = keys.attr
    local attrs = {
        [a.base_armor] = 40,
        [a.equipment_armor] = 10,
        [a.armor_bonus_rate] = 0.5,
        [a.armor_final_rate] = 0.2,
    }
    local v = derived.effective_armor(attrs)
    T.assert_near(v, 90, 1e-9)
end)

T.test("effective_cooldown_factor clamps at 400%", function()
    local a = keys.attr
    local attrs = {
        [a.cooldown_reduction] = 10,
    }
    local v = derived.effective_cooldown_factor(attrs)
    T.assert_near(v, 0.2, 1e-9)
end)
