function standd:game/target/new
clear @a #standd:valid[custom_data~{d_artist:1}]
execute if score GIVEN_TIME calc.dah matches 12.. run scoreboard players remove GIVEN_TIME calc.dah 2