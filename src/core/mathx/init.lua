---@class MathxModule
---@field utils MathxUtilsModule
---@field displacement MathxDisplacementModule
---@field interpolation MathxInterpolationModule
---@field geometry MathxGeometryModule
---@field random_weighted MathxRandomWeightedModule
---@field weighted_pool MathxWeightedPoolModule

---@type MathxModule
return {
    utils = require("mathx.utils"),
    displacement = require("mathx.displacement"),
    interpolation = require("mathx.interpolation"),
    geometry = require("mathx.geometry"),
    random_weighted = require("mathx.random_weighted"),
    weighted_pool = require("mathx.weighted_pool"),
}
