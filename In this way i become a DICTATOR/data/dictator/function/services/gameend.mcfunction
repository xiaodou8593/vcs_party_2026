schedule clear dictator:time/exec_per_sec
#function dictator:load

execute store result score inp int run random value 10..20

execute store result score $rewarding_counts int if entity @a[scores={score=20..}]

scoreboard players operation inp int /= $rewarding_counts int

execute as @a[scores={score=20..}] run function dictator:gain_emerald

data modify storage vp_core:io game_state set value "over"