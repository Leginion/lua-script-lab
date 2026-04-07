local T = require("tests.testlib")
local M = require("mathx.utils")

---@param v number
---@return fun(): number
local function rng_fixed(v)
    return function()
        return v
    end
end

T.test("math_utils: equidistant_displacement computes linear offsets", function()
    T.assert_equal(M.equidistant_displacement(1, 3, 10), 10)
    T.assert_equal(M.equidistant_displacement(2, 3, 10), 13)
    T.assert_equal(M.equidistant_displacement(4, 3, 10), 19)
end)

T.test("math_utils: centered_equidistant_displacement keeps center symmetry", function()
    local odd = {
        M.centered_equidistant_displacement(1, 5, 2, 0),
        M.centered_equidistant_displacement(2, 5, 2, 0),
        M.centered_equidistant_displacement(3, 5, 2, 0),
        M.centered_equidistant_displacement(4, 5, 2, 0),
        M.centered_equidistant_displacement(5, 5, 2, 0),
    }
    T.assert_equal(odd, { -4, -2, 0, 2, 4 })

    local even = {
        M.centered_equidistant_displacement(1, 4, 2, 10),
        M.centered_equidistant_displacement(2, 4, 2, 10),
        M.centered_equidistant_displacement(3, 4, 2, 10),
        M.centered_equidistant_displacement(4, 4, 2, 10),
    }
    T.assert_equal(even, { 7, 9, 11, 13 })
end)

T.test("math_utils: lerp and clamp basic behavior", function()
    T.assert_near(M.lerp(10, 20, 0.25), 12.5, 1e-9)
    T.assert_equal(M.clamp(5, 0, 10), 5)
    T.assert_equal(M.clamp(-1, 0, 10), 0)
    T.assert_equal(M.clamp(12, 0, 10), 10)
    T.assert_equal(M.clamp(12, 10, 0), 10)
end)

T.test("math_utils: degree and radian conversion", function()
    local rad = M.deg_to_rad(180)
    T.assert_near(rad, math.pi, 1e-12)

    local deg = M.rad_to_deg(math.pi / 2)
    T.assert_near(deg, 90, 1e-12)
end)

T.test("math_utils: polar and cartesian conversion roundtrip", function()
    local x, y = M.polar_to_cartesian(10, M.deg_to_rad(30), 5, -3)
    local r, a = M.cartesian_to_polar(x, y, 5, -3)
    T.assert_near(r, 10, 1e-9)
    T.assert_near(a, M.deg_to_rad(30), 1e-9)
end)

T.test("math_utils: quadratic/cubic/general bezier", function()
    T.assert_near(M.quadratic_bezier(0.5, 0, 10, 20), 10, 1e-9)
    T.assert_near(M.cubic_bezier(0.25, 0, 10, 20, 30), 7.5, 1e-9)
    T.assert_near(M.bezier(0.25, { 0, 10, 20, 30 }), 7.5, 1e-9)
end)

T.test("math_utils: weighted_random_index deterministic picks", function()
    local weights = { 1, 3, 6 }
    T.assert_equal(M.weighted_random_index(weights, rng_fixed(0.0)), 1)
    T.assert_equal(M.weighted_random_index(weights, rng_fixed(0.2)), 2)
    T.assert_equal(M.weighted_random_index(weights, rng_fixed(0.95)), 3)
end)

T.test("math_utils: weighted_random returns value and metadata", function()
    local items = {
        { value = "A", weight = 1 },
        { value = "B", weight = 2 },
        { value = "C", weight = 7 },
    }
    local value, index, item = M.weighted_random(items, rng_fixed(0.85))
    T.assert_equal(value, "C")
    T.assert_equal(index, 3)
    T.assert_equal(item.value, "C")
    T.assert_equal(item.weight, 7)
end)

T.test("math_utils: weighted_pool supports pick and remove", function()
    local pool = M.new_weighted_pool({
        { value = "alpha", weight = 1 },
        { value = "beta", weight = 2 },
        { value = "gamma", weight = 3 },
    })

    T.assert_equal(pool:size(), 3)
    T.assert_equal(pool:total_weight(), 6)

    local picked = pool:pick_and_remove(rng_fixed(0.9))
    T.assert_equal(picked, "gamma")
    T.assert_equal(pool:size(), 2)
    T.assert_equal(pool:total_weight(), 3)
end)

T.test("math_utils: validates invalid weighted input", function()
    local ok1, err1 = pcall(function()
        M.weighted_random_index({ 0, 0 }, rng_fixed(0.2))
    end)
    T.assert_equal(ok1, false)
    T.assert_equal(type(err1), "string")

    local ok2, err2 = pcall(function()
        local p = M.new_weighted_pool()
        p:add("x", -1)
    end)
    T.assert_equal(ok2, false)
    T.assert_equal(type(err2), "string")
end)
