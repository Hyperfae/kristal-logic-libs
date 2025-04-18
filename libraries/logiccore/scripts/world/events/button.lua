---@class Event.button : LogicEvent
local event, super = Class(LogicEvent, "button")

function event:init(data)
    super.init(self,data)
end

function event:onEnter(player)
    if not player.is_player then return end
    self:setOutput(true)
end
function event:onExit(player)
    if not player.is_player then return end
    self:setOutput(false)
end

function event:onReady()
    super.onReady(self)
    self:setOutput(false)
end

function event:draw()
    if self.output_value then
        Draw.setColor({0.8,0.8,0.8})
    else
        Draw.setColor({0.4,0.4,0.4})
    end
    love.graphics.rectangle("fill", 0,0,self.width,self.height)
    super.draw(self)
end

return event