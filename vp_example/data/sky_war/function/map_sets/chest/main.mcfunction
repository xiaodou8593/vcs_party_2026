#sky_war:map_sets/chest/main
# sky_war:map_sets/chest/tick调用
# 实体对象主程序

scoreboard players set res int 0
scoreboard players operation temp_team int = @s sw_team
execute as @a[tag=vp_gamer,distance=..8] unless score @s sw_team = temp_team int run scoreboard players set res int 1

execute if score @s locked matches 1 if score res int matches 0 run function sky_war:map_sets/chest/unlock
execute if score @s locked matches 0 if score res int matches 1 run function sky_war:map_sets/chest/lock