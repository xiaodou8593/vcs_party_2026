#sky_war:pro_sys/angel_bow/_gain
# 获取天使弓套件

function sky_war:items/angel_bow/_gain
data modify entity 0-0-0-0-2 item set from storage sky_war:io result
item replace entity @s container.0 from entity 0-0-0-0-2 container.0
give @s minecraft:spectral_arrow[minecraft:custom_data={sw_sys_item:1b}] 64

execute if data storage vp_core:io {game_state:"prepared"} \
	run tellraw @s ["",{"text":"[sky_war]: ","color":"dark_purple", "bold":true}, {"text":"你已获得","color":"gray"}, {"text":"天使弓","color":"yellow","italic":false,"bold":true}, {"text":"套件！","color":"gray"}]
execute if data storage vp_core:io {game_state:"prepared"} \
	run tellraw @s ["",{"text":"[sky_war]: ","color":"dark_purple", "bold":true}, {"text":"辅助队友标记敌人发光，并提供夜视支持！","color":"gray"}]