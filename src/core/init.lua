---@class RootModule
---@field keys AttrKeysModule
---@field formulas AttrFormulasModule
---@field derived AttrDerivedModule
---@field entity_attr_component EntityAttrComponent
---@field refresh RefreshModule
---@field event EventModule
---@field mathx MathxModule

---@type RootModule
return {
    keys = require("attr.keys"),
    formulas = require("attr.formulas"),
    derived = require("attr.derived"),
    entity_attr_component = require("attr.entity_attr_component"),
    refresh = require("attr.refresh"),
    event = require("event"),
    mathx = require("mathx"),
}
