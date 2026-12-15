-- qbx_core also does require '@ox_inventory.data.weapons' and reads .Weapons, .Components and .Ammo
-- (label, weight, ammoname, client.image, description). We build them from pdd_inventory's item table
-- (shared/items.lua there): items of type weapon / component / ammo.
local items = exports.pdd_inventory:Items()

local out = { Weapons = {}, Components = {}, Ammo = {} }

for name, def in pairs(items) do
    local entry = {
        label       = def.label,
        weight      = def.weight or 0,
        description = def.description,
        ammoname    = def.ammo,
        client      = def.image and { image = def.image } or nil,
    }
    if def.type == 'weapon' then
        out.Weapons[name:upper()] = entry   -- ox keys weapons in upper case (WEAPON_PISTOL)
    elseif def.type == 'component' then
        out.Components[name] = entry
    elseif def.type == 'ammo' then
        out.Ammo[name] = entry
    end
end

return out
