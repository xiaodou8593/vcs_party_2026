scoreboard players operation #sec calc.dah = $round_time calc.dah
scoreboard players operation #mod calc.dah = $round_time calc.dah
scoreboard players operation #sec calc.dah /= #20 calc.dah
scoreboard players operation #mod calc.dah %= #20 calc.dah
scoreboard players add #sec calc.dah 1
scoreboard players remove $round_time calc.dah 1
execute if score #mod calc.dah matches 0 run function standd:game/target/round/click

title @a actionbar {score:{name:"#sec",objective:"calc.dah"},bold:true,color:"red"}
execute if score $round_time calc.dah matches 0 run function standd:game/target/round/time