local T = require("tests.testlib")
local keys = require("attr.keys")
local EntityAttrComponent = require("attr.entity_attr_component")
local refresh = require("attr.refresh")

T.test("refresh keeps life ratio after max life change", function()
    local a = keys.attr
    local s = keys.state

    local entity = EntityAttrComponent.new({
        attrs = {
            [a.mana_base] = 100,
            [a.mana_bonus] = 0.5,
            [a.attack_speed_final] = 1.2,
            [a.attack_interval] = 0.1,
            [a.attack_range_effective] = 500,
            [a.move_speed] = 300,
            [a.hero_move_speed] = 50,
            [a.str_final] = 10.8,
            [a.agi_final] = 20.2,
            [a.int_final] = 30.6,
            [a.hp_max_final] = 200,
            [a.attack_final] = 40,
            [a.armor_effective] = 12,
        },
        state = {
            [s.life] = 50,
            [s.max_life] = 100,
        },
    })

    local snapshot = refresh.apply(entity)
    T.assert_equal(snapshot[s.max_life], 200)
    T.assert_equal(snapshot[s.max_mana], 150)
    T.assert_near(snapshot[s.life], 100, 1e-9)
    T.assert_equal(snapshot[s.base_damage], 39)
    T.assert_equal(snapshot[s.attack_interval], 0.2)
    T.assert_equal(snapshot[s.acquire_range], 600)
    T.assert_equal(snapshot[s.move_speed], 350)
end)

T.test("refresh returns error when entity is dead", function()
    local a = keys.attr
    local s = keys.state

    local entity = EntityAttrComponent.new({
        attrs = {
            [a.hp_max_final] = 100,
        },
        state = {
            [s.life] = 0,
            [s.max_life] = 100,
        },
    })

    local snapshot, err = refresh.apply(entity)
    T.assert_equal(snapshot, nil)
    T.assert_equal(err, "entity is dead")
end)
