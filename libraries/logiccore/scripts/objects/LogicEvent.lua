---@class LogicEvent : Event
local LogicEvent, super = Class(Event)

---@param data table
function LogicEvent:init(data,...)
    super.init(self,data,...)
    local properties = type(data) == "table" and data.properties or {}
    local output = Utils.parsePropertyList("output", properties)
    self.logic_output_ids = {}
    for index, value in ipairs(output) do
        self.logic_output_ids[index] = value.id
    end
    self.logic_inputs = {}
    self.inputs = {}
end

function LogicEvent:postLoad()
    super.postLoad(self)
    ---@type LogicEvent[]
    self.logic_outputs = {}
    for index, value in ipairs(self.logic_output_ids) do
---@diagnostic disable-next-line: assign-type-mismatch
        self.logic_outputs[index] = self.world.map:getEvent(value)
        assert(self.logic_outputs[index].setInput, "Attempted to connect a LogicEvent to a non-LogicEvent")
        table.insert(self.logic_outputs[index].logic_inputs, self)
    end
    self.world.map.timer:script(function (wait)
        self.ready = true
        wait(0)
        self:onReady()
        -- self:onReady()
    end)
end

function LogicEvent:onReady()
    self:setOutput(false)
end

function LogicEvent:draw()
    super.draw(self)
    if DEBUG_RENDER then
        love.graphics.setLineWidth(4)
        if self.output_value then
            Draw.setColor(COLORS.white)
        else
            Draw.setColor(COLORS.dkgray)
        end
        for _, output in ipairs(self.logic_outputs) do
            local rx, ry = output:getRelativePosFor(self)
            local ox, oy = output:getOriginExact()
            local w,h = Object.getSize(output)
            -- This line is utterly incomprehensible but whatever
            local x,y = rx + (((w - (ox*2))/2)),ry + (((h - (oy*2))/2))
            love.graphics.line(self.width/2, self.height/2, x,y)
        end
    end
end

function LogicEvent:setOutput(value)
    assert(type(value) == "boolean", "Bad arg #1 to setOutput: Expected boolean, got "..type(value)..".")
    self.output_value = value
    for _, output in ipairs(self.logic_outputs) do
        output:setInput(Utils.getIndex(output.logic_inputs, self), value)
    end
end

---@param index number
---@param value boolean
function LogicEvent:setInput(index, value)
    self.inputs[index] = value
    if self.ready then
        self:onSetInput(index,value)
    end
end

function LogicEvent:onSetInput(index, value) end

return LogicEvent