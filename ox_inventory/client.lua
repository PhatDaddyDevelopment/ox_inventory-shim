-- ox_inventory compat shim (client). Forwards to pdd_inventory. Do not put logic here.

local forward = {
    'openInventory', 'openNearbyInventory', 'closeInventory', 'Search', 'GetItemCount', 'GetPlayerItems',
    'GetSlotsWithItem', 'GetSlotIdWithItem', 'Items', 'getCurrentWeapon', 'displayMetadata', 'weaponWheel',
}

for _, name in ipairs(forward) do
    exports(name, function(...)
        return exports.pdd_inventory[name](exports.pdd_inventory, ...)
    end)
end
