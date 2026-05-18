#sky_war:respawn_timer
# sky_war:main调用

scoreboard players remove @s sw_respawn_timer 1
title @s subtitle [{"text":"等待复活: ","color":"gray"},{"score":{"name":"@s","objective":"sw_respawn_timer"},"color":"gray"}]
execute if score @s sw_respawn_timer matches ..0 run function sky_war:respawn