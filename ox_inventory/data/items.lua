-- qbx_core does require '@ox_inventory.data.items' to build its item list.
-- We hand it pdd_inventory's item table (shared/items.lua in pdd_inventory) plus any items you put in data/custom_items.lua.
-- (pdd_inventory reads custom_items.lua itself too, through its item auto-sync. Adding them here as well means qbx_core
-- already knows them even if it loads before pdd_inventory has finished its first sync.)
local items = exports.pdd_inventory:Items()

local chunk = LoadResourceFile('ox_inventory', 'data/custom_items.lua')
if chunk and chunk ~= '' then
    local fn = load(chunk, '@@ox_inventory/data/custom_items.lua', 't', {})
    local ok, custom = pcall(fn or function() end)
    if ok and type(custom) == 'table' then
        for name, def in pairs(custom) do
            if type(name) == 'string' and type(def) == 'table' and items[name:lower()] == nil then items[name:lower()] = def end
        end
    end
end

return items
