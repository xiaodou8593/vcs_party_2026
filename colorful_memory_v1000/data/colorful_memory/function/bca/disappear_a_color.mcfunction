$fill ~-7 ~ ~-7 ~6 ~ ~6 minecraft:air replace minecraft:$(block_name)
clone ~-7 ~ ~-7 ~6 ~ ~6 ~-7 ~3 ~-7 filtered minecraft:air normal
execute at @a[tag=vp_player] run playsound minecraft:block.glass.break player @s ~ ~ ~ 2 0.75