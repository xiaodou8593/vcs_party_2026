#sky_war:pro_sys/flame_bow/_gain
# 获取火焰弓套件

function sky_war:items/flame_bow/_gain
data modify entity 0-0-0-0-2 item set from storage sky_war:io result
item replace entity @s container.0 from entity 0-0-0-0-2 container.0
give @s arrow[minecraft:custom_data={sw_sys_item:1b}] 128

execute if data storage vp_core:io {game_state:"prepared"} \
	run tellraw @s ["",{"text":"[sky_war]: ","color":"dark_purple", "bold":true}, {"text":"你已获得","color":"gray"}, {"text":"火焰弓","color":"dark_red","italic":false,"bold":true}, {"text":"套件！","color":"gray"}]
execute if data storage vp_core:io {game_state:"prepared"} \
	run tellraw @s ["",{"text":"[sky_war]: ","color":"dark_purple", "bold":true}, {"text":"对敌人一发入魂吧！","color":"gray"}]