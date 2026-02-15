#vp_hunger:test

setblock ~ ~ ~ chest
data modify storage vp_core:io input set from storage vp_hunger:class food_supply
scoreboard players set inp int 10
function vp_core:utils/_fill_chest
data modify block ~ ~ ~ Items set from storage vp_core:io result