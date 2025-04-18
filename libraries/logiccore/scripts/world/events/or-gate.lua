---@class Event.or-gate : LogicGate
local event, super = Class(LogicGate, "or-gate")

function event:init(data)
    super.init(self,data)
end

function event:doLogic(...)
    local n = select("#", ...)
    for i=1,n do
        if select(i, ...) then return true end
    end
    return false
end

return event