effect give @s resistance 2 10 true
effect give @s saturation 2 10 true
effect give @s regeneration 2 10 true
effect give @s speed 2 1 true


execute if score $round_time calc.dah matches 1.. if entity @s[tag=!d.artist.died] run function standd:game/target/update
execute if entity @s[tag=!d.artist.died] if block ~ ~-0.5 ~ barrier run function standd:game/player/failed