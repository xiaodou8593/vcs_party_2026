scoreboard players set #to_remove gc 0
execute on origin if entity @s[tag=this] run scoreboard players set #to_remove gc 1
execute if score #to_remove gc matches 1 run kill @s
