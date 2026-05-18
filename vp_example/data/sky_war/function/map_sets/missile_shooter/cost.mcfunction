#sky_war:map_sets/missile_shooter/cost
# sky_war:map_sets/missile_shooter/fill_cnt调用

execute store result score temp_cnt int run data get storage sky_war:io items[0].count
scoreboard players operation temp_d int = res int
scoreboard players operation temp_d int < temp_cnt int

scoreboard players operation res int -= temp_d int
execute store result storage sky_war:io items[0].count int 1 run scoreboard players operation temp_cnt int -= temp_d int
execute if score res int matches 0 run return fail
data modify storage sky_war:io items append from storage sky_war:io items[0]
data remove storage sky_war:io items[0]
function sky_war:map_sets/missile_shooter/cost