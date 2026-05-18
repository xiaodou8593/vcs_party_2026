scoreboard players operation inp int = @s gc.money
scoreboard players operation inp int *= #8 gc
scoreboard players operation inp int /= #5 gc
scoreboard players add inp int 8
scoreboard players operation inp int < #15 gc
execute store result score end_gain gc run scoreboard players operation inp int > #5 gc
function vp_core:emerald/_add
