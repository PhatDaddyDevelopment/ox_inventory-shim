# ox_inventory-shim

Compatibility shim for **PhatDaddy Development's pdd_inventory**. It lets **QBox** and **ESX** servers run pdd_inventory.

This is **not** the real ox_inventory and it is **not standalone**. It is a tiny resource that answers to the name `ox_inventory` and forwards every export to pdd_inventory, which does the real work. pdd_inventory is required.

| | |
|---|---|
| Frameworks | QBox, ESX |
| Not for | QB-Core (use [qb-inventory_shim](https://github.com/PhatDaddyDevelopment/qb-inventory_shim)) |
| Requires | pdd_inventory **0.25.0** or newer, and pdd_bridge |
| Docs | https://docs.phatdaddydevelopment.com |

## Install

1. Download this repo (Code > Download ZIP, or the release zip).
2. The folder that matters is `ox_inventory/`. If your download folder is named `ox_inventory-shim-main`, open it and copy the inner `ox_inventory` folder. The folder you put in `resources` must be named exactly `ox_inventory`.
3. Remove your real ox_inventory first (delete or move it). Never run both.
4. Start order in server.cfg:

**QBox**
```
ensure pdd_bridge
ensure pdd_inventory
ensure ox_inventory   # this shim
ensure qbx_core
```

**ESX**
```
ensure pdd_bridge
ensure pdd_inventory
ensure ox_inventory   # this shim, BEFORE es_extended
ensure es_extended
```
ESX turns on its ox mode when a resource named `ox_inventory` exists, so the shim must start before es_extended.

## Restarting
The shim depends on pdd_inventory, so `restart pdd_inventory` also stops the shim. Run `ensure ox_inventory` afterwards.

## Custom items (QBox)
Put your own items in `ox_inventory/data/custom_items.lua` (ox_inventory format). pdd_inventory picks them up by itself.

## License
All rights reserved. Copyright PhatDaddy Development. Free to use with pdd_inventory on your own server; no redistribution or resale.

