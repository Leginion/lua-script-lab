local T = require("tests.testlib")
local formulas = require("attr.formulas")

T.test("ks_dfp_A uses base + atk*b", function()
    T.assert_equal(formulas.ks_dfp_A(120, 30, 0.5), 90)
end)

T.test("ks_dfp_B includes key contribution", function()
    T.assert_equal(formulas.ks_dfp_B(100, 20, 0.2, 50, 0.1), 45)
end)

T.test("ks_dfp_C applies final coefficient", function()
    T.assert_equal(formulas.ks_dfp_C(100, 20, 0.2, 50, 0.1, 1.5), 67.5)
end)

T.test("armor reduction formula matches demo pattern", function()
    local rate = formulas.armor_reduction_rate(100)
    T.assert_near(rate, 0.5, 1e-9)
end)
