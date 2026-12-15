-- ox_inventory compat shim (server).
-- Scripts written for ox_inventory call exports.ox_inventory:Something(...). This resource owns that name
-- and forwards each call to pdd_inventory, which does the real work.
-- Do not put logic here. Fixes go in pdd_inventory.

local forward = {
    'Search', 'AddItem', 'RemoveItem', 'GetItem', 'GetItemCount', 'GetSlot', 'GetSlotsWithItem',
    'GetSlotIdWithItem', 'GetInventoryItems', 'GetInventory', 'SetMetadata', 'CanCarryItem',
    'SetMaxWeight', 'Items', 'ClearInventory', 'SetItem', 'RegisterStash', 'RegisterShop', 'forceOpenInventory',
    'ConfiscateInventory', 'ReturnInventory', 'registerHook', 'removeHooks',
    -- 0.25.0: ESX (ox mode) needs these two; es_extended throws without them
    'CanSwapItem', 'setPlayerInventory',
}

for _, name in ipairs(forward) do
    exports(name, function(...)
        return exports.pdd_inventory[name](exports.pdd_inventory, ...)
    end)
end
