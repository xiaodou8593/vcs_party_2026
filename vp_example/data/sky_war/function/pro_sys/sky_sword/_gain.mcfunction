#sky_war:pro_sys/sky_sword/_gain
# 获取天空之剑套件

function sky_war:items/sky_sword/_gain
data modify entity 0-0-0-0-2 item set from storage sky_war:io result
item replace entity @s container.0 from entity 0-0-0-0-2 container.0

execute if data storage vp_core:io {game_state:"prepared"} \
	run tellraw @s ["",{"text":"[sky_war]: ","color":"dark_purple", "bold":true}, {"text":"你已获得","color":"gray"}, {"text":"天空之剑","color":"gold","italic":false,"bold":true}, {"text":"套件！","color":"gray"}]
execute if data storage vp_core:io {game_state:"prepared"} \
	run tellraw @s ["",{"text":"[sky_war]: ","color":"dark_purple", "bold":true}, {"text":"主手或副手持有，展开空中搏斗！","color":"gray"}]