package.path = table.concat({
    "./src/core/?.lua",
    "./src/core/?/init.lua",
    "./src/?.lua",
    "./src/?/init.lua",
    "./tests/?.lua",
    "./tests/?/init.lua",
    package.path,
}, ";")

require("tests.specs.formulas_spec")
require("tests.specs.derived_spec")
require("tests.specs.refresh_spec")
require("tests.specs.event_bus_spec")
require("tests.specs.event_manager_spec")
require("tests.specs.math_utils_spec")

local testlib = require("tests.testlib")
testlib.run()
