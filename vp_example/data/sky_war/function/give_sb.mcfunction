#sky_war:give_sb
# sky_war:timer_main调用

scoreboard players set @s sw_sb_timer 10

execute store result score temp_cnt int run clear @s minecraft:snowball 0
execute if score temp_cnt int matches 10.. run return fail

give @s minecraft:snowball[minecraft:custom_data={sw_sys_item:1b}]