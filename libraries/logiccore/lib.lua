local lib = {}

function lib:init()
    -- TODO: Remove this when KristalTeam/Kristal#350 is merged
    Utils.hook(Utils, "absoluteToLocalPath", function(_,prefix, image, path)
        prefix = Mod.info.path .. "/" .. prefix

        -- Split paths by seperator
        local base_path = Utils.split(path, "/")
        local dest_path = Utils.split(image, "/")
        do
            local up_count = 0
            while dest_path[1] == ".." do
                up_count = up_count + 1
                -- Move up one directory
                table.remove(base_path, #base_path)
                table.remove(dest_path, 1)
            end
            if dest_path[1] == "libraries" then
                for i = 2, up_count do
                    table.remove(dest_path, 1)
                end
            end
        end
    
        local final_path = table.concat(Utils.merge(base_path, dest_path), "/")
    
        -- Strip prefix
        local has_prefix
        has_prefix, final_path = Utils.startsWith(final_path, prefix)
        --print(prefix, final_path, has_prefix)
        if not has_prefix then return nil end
    
        -- Strip extension
        return final_path:sub(1, -1 - (final_path:reverse():find("%.") or 0))
    end)
end
lib.LOGIC_GATE_IDS = {
    [0] = "or",
    [1] = "nor",
    [2] = "and",
    [3] = "nand",
    [7] = "xor",
    [8] = "xnor",
    -- [9] = "not",
}

---@param world World
function lib:loadController(world, name, data)
    if not data.gid then return end
    -- Please please please never be the previous map
    local map = world.map
    local tileset, id = map:getTileset(data.gid)
    if tileset.id ~= "logicgates" then return end
    local gatetype = self.LOGIC_GATE_IDS[id]
    if not gatetype then return end
    return Registry.createEvent(gatetype .. "-gate", data)
end

return lib