#sky_war:give_fw
# sky_war:timer_main调用

scoreboard players set @s sw_fw_timer 20

execute store result score temp_cnt int run clear @s minecraft:firework_rocket 0
execute if score temp_cnt int matches 3.. run return fail

give @s minecraft:firework_rocket[minecraft:fireworks={flight_duration:3},minecraft:custom_data={sw_sys_item:1b}]