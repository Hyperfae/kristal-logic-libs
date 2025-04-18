---@class Event.led : LogicEvent
local event, super = Class(LogicEvent, "led")

---@param data table
function event:init(data)
    super.init(self,data)
    self.state = false
end

function event:setInput(index, value)
    assert(index == 1, "Too many inputs to LED!")
    self.state = value
end

function event:draw()
    super.draw(self)
    if self.state then
        Draw.setColor({1,1,0.8})
    else
        Draw.setColor({0.2,0.2,0.2})
    end
    love.graphics.rectangle("fill", 0,0,self.width,self.height)
end

return event