#sky_war:pro_sys/laser_bow/_gain
# 获取镭射弓套件

function sky_war:items/laser_bow/_gain
data modify entity 0-0-0-0-2 item set from storage sky_war:io result
item replace entity @s container.0 from entity 0-0-0-0-2 container.0
give @s arrow[minecraft:custom_data={sw_sys_item:1b}] 128

execute if data storage vp_core:io {game_state:"prepared"} \
	run tellraw @s ["",{"text":"[sky_war]: ","color":"dark_purple", "bold":true}, {"text":"你已获得","color":"gray"}, {"text":"镭射弓","color":"aqua","italic":false,"bold":true}, {"text":"套件！","color":"gray"}]
execute if data storage vp_core:io {game_state:"prepared"} \
	run tellraw @s ["",{"text":"[sky_war]: ","color":"dark_purple", "bold":true}, {"text":"运用大范围闪电攻击敌人！","color":"gray"}]