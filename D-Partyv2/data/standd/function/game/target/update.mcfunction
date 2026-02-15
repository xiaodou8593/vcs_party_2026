execute store result score #temp calc.dah run clear @s #standd:valid[custom_data~{d_artist:1}] 0
execute if score #temp calc.dah matches 3 run return 1

clear @s
function standd:game/target/cases
item replace entity @s hotbar.4 from entity @s hotbar.3
item replace entity @s hotbar.5 from entity @s hotbar.4
