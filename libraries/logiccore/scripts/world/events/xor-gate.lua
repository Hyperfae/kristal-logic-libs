---@class Event.xor-gate : LogicGate
local event, super = Class(LogicGate, "xor-gate")

function event:init(data,...)
    super.init(self,data,...)
end

function event:doLogic(...)
    return not ...
end

return event