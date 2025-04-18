---@class Event.and-gate : LogicGate
local event, super = Class(LogicGate, "and-gate")

function event:init(data,...)
    super.init(self,data,...)
end

function event:doLogic(...)
    local n = select("#", ...)
    for i=1,n do
        if not select(i, ...) then return false end
    end
    return true
end

return event