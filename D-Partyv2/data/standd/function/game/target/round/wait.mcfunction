scoreboard players remove $round_time calc.dah 1
clear @a #standd:valid[custom_data~{d_artist:1}]
execute if score $round_time calc.dah matches -60 run function standd:game/plate/random
execute if score $round_time calc.dah matches ..-120 run function standd:game/target/round/new_round

execute if score $round_time calc.dah matches ..-60 run title @a actionbar [{text:"== 第 ",color:"yellow"},{score:{name:"THIS_ROUND",objective:"calc.dah"},color:"aqua"}, " 轮 =="]