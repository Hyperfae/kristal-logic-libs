---@class Event.not-gate : LogicGate
local event, super = Class(LogicGate, "not-gate")

function event:init(data,...)
    super.init(self,data,...)
end

function event:doLogic(...)
    return not ...
end

return event