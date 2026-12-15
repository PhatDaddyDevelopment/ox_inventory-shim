# ox_inventory (PDD compat shim)
**Author:** PhatDaddy Development

Tiny resource that answers to the name `ox_inventory` and forwards every export to `pdd_inventory`.
Needed because a manifest `provide` does not let qbx_core read `ox_inventory/data/items.lua` or see a real version.

ESX: the same folder works for ESX. ESX turns on its ox mode when a resource named ox_inventory exists, so start it BEFORE es_extended (`ensure pdd_inventory`, `ensure ox_inventory`, then `ensure es_extended`).

Install: put this folder in `resources` as `ox_inventory` (where your old ox_inventory was) and `ensure ox_inventory` AFTER `pdd_inventory` and BEFORE `qbx_core`.

## Restarting
This shim depends on pdd_inventory, so `restart pdd_inventory` also stops it and does NOT start it again.
After restarting pdd_inventory, run `ensure ox_inventory` (and `ensure` anything else that stopped with it,
for example ox_fuel or qbx_ambulancejob). Scripts calling ox_inventory exports (mm_radio etc.) throw
"No such export ... in resource ox_inventory" while the shim is stopped.
