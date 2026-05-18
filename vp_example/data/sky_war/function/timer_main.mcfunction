#sky_war:timer_main
# sky_war:main调用

execute if score @s sw_respawn_timer matches 1.. run function sky_war:respawn_timer

scoreboard players remove @s sw_fw_timer 1
execute if score @s sw_fw_timer matches ..0 run function sky_war:give_fw

scoreboard players remove @s sw_sb_timer 1
execute if score @s sw_sb_timer matches ..0 run function sky_war:give_sb