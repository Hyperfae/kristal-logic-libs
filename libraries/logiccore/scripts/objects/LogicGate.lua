---@class LogicGate: LogicEvent
local LogicGate, super = Class("LogicEvent")
---@fenv table

function LogicGate:init(data,...)
    super.init(self, data,...)
    assert(self.x)
    local properties = type(data) == "table" and data.properties or {}
    self.data = data
    self.origin_y = 1
end


function LogicGate:update()
    super.update(self)
    local inputs_to_remove = {}
    for _, input in ipairs(self.logic_inputs) do
        if input:isRemoved() then
            table.insert(inputs_to_remove, input)
        end
    end
    for _,input in ipairs(inputs_to_remove) do
        local index = Utils.getIndex(self.logic_inputs, input)
        table.remove(self.logic_inputs, index)
        table.remove(self.inputs, index)
    end
    if #self.inputs == 0 then
        self.inputs[1] = false
    end
    if #inputs_to_remove > 0 then
        self:setOutput(self:doLogic(Utils.unpack(self.inputs)))
    end
end

function LogicGate:onAdd(parent)
    super.onAdd(self,parent)
    if self.data and not self.tileobject then
        self.tileobject = self.world.map:createTileObject(self.data, 0, self.height)
        if self.tileobject then
            self.tileobject.rotation = 0
            self.tileobject.debug_select = false
            self:addChild(self.tileobject)
        end
    end
end

function LogicGate:draw()
    if not DEBUG_RENDER then return end
    super.draw(self)
end

function LogicGate:doLogic(...)
    error("No logic defined!")
end

function LogicGate:onReady()
    self:setParent(self.world) -- Required to bypass World.controller_parent
    self.ready = true
    if #self.logic_inputs == 0 then
        self:setInput(1, false)
    end
end

function LogicGate:onSetInput(index, value)
    self:setOutput(self:doLogic(Utils.unpack(self.inputs)))
end

return LogicGate