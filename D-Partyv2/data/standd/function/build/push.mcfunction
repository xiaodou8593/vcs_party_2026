execute at @e[type=marker,tag=standd] run clone ~-1 ~-1 ~-1 ~46 ~-1 ~46 ~-1 ~ ~-1 filtered bedrock
execute as @e[type=marker,tag=standd] at @s run tp @s ~ ~1 ~
execute at @e[type=marker,tag=standd] run fill ~-1 ~ ~-1 ~46 ~ ~46 bedrock
execute at @e[type=marker,tag=standd] run fill ~ ~ ~ ~45 ~ ~45 white_terracotta