scoreboard players set inp int 3
scoreboard players operation inp int += @s gc.money
scoreboard players operation inp int < #2 gc
execute store result score end_gain gc run scoreboard players operation inp int > #1 gc
function vp_core:emerald/_add
