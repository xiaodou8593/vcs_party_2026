execute at @e[tag=bca_colorful_memory_center_marker,limit=1] run fill ~-7 ~3 ~-7 ~6 ~3 ~6 minecraft:glass
bossbar set colorful_memory:time max 80
scoreboard players set #timer CMgloCtir 80
tellraw @a {"text":"[有色记忆]开始！对应颜色的方块将消失，小心不要掉下去","color":"gold"}
execute at @a[tag=vp_player] run playsound minecraft:entity.player.levelup player @s ~ ~ ~ 2 2
data modify storage colorful_memory:main micro.block_name set from storage colorful_memory:main disappear_sequence[0]
function colorful_memory:bca/update_color_going_to_disappear with storage colorful_memory:main micro
scoreboard players set #state CMgloCtir 1