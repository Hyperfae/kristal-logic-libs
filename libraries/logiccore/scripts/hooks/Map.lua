---@class Map : Map
local Map, super = Class("Map")

-- *Override* Called when a solution
function Map:onPuzzleComplete()
    self:setFlag("puzzle_done", true)
end

return Map