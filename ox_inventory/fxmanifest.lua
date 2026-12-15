fx_version "cerulean"
game "gta5"
lua54 "yes"

name        "ox_inventory"
description "PDD compatibility shim: answers as ox_inventory and forwards every call to pdd_inventory"
author      "PhatDaddy Development"
-- Compat number: qbx_core (through ox_lib) demands ox_inventory >= 2.42.1. Raise it if a script asks for newer.
version     "2.42.1"

dependencies {
    "pdd_inventory",
}

server_script "server.lua"
client_script "client.lua"

files {
    "data/items.lua",
    "data/weapons.lua",
}
