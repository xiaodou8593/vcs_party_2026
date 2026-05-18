#sky_war:map_sets/missile_shooter/main
# sky_war:map_sets/missile_shooter/tick调用
# 实体对象主程序

function sky_war:map_sets/missile_shooter/_update_text
execute if score @s timer matches 1.. run scoreboard players remove @s timer 1
execute unless score @s timer matches ..0 run return fail

execute if score @s cnt matches ..0 at @s run return run function sky_war:map_sets/missile_shooter/fill_cnt

scoreboard players operation temp_team int = @s sw_team
scoreboard players set res int 0
execute at @s as @a[tag=vp_gamer,distance=15..75] unless score @s sw_team = temp_team int run scoreboard players set res int 1
execute if score res int matches 0 run return fail

data modify storage sky_war:io input set value {target_id:0,velocity:[0.0d,0.8d,0.0d]}
execute if score @s sw_team matches 0 as @a[tag=vp_gamer,distance=15..75,limit=1,sort=random,scores={sw_team=1}] store result storage sky_war:io input.target_id int 1 run scoreboard players get @s vp_player_id
execute if score @s sw_team matches 1 as @a[tag=vp_gamer,distance=15..75,limit=1,sort=random,scores={sw_team=0}] store result storage sky_war:io input.target_id int 1 run scoreboard players get @s vp_player_id
execute at @s run function sky_war:missile/_new
scoreboard players remove @s cnt 1