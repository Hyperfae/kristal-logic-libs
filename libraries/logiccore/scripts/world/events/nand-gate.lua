---@class Event.nand-gate : Event.and-gate
local event, super = Class("and-gate", "nand-gate")

function event:init(data,...)
    super.init(self,data,...)
end

function event:doLogic(...)
    return not super.doLogic(self, ...)
end

return event