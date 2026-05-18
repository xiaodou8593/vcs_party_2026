scoreboard players operation $population int = $population_constant int

scoreboard players add $current_rank int 1
scoreboard players operation $compare_rank int = $current_rank int
scoreboard players add $compare_rank int 1
scoreboard players set $compare_success boolean 0
execute as @a if score @s rank = $compare_rank int run tag @s add compare_rank
execute as @a if score @s rank = $current_rank int run tag @s add current_rank

execute store success score $compare_success boolean as @a[tag=current_rank,limit=1] if score @s vote < @a[tag=compare_rank,limit=1] vote run scoreboard players add @s rank 1
execute as @a[tag=compare_rank,limit=1] if score @s vote < @a[tag=current_rank,limit=1] vote run scoreboard players set $compare_success boolean 0

execute as @a[tag=current_rank,limit=1] if score @s vote > @a[tag=compare_rank,limit=1] vote run scoreboard players set $compare_success boolean 0
execute store success score $compare_success boolean as @a[tag=compare_rank,limit=1] if score @s vote > @a[tag=current_rank,limit=1] vote run scoreboard players remove @s rank 1

execute as @a[tag=current_rank,limit=1] if score @s vote = @a[tag=compare_rank,limit=1] vote if score @s rank > @a[tag=compare_rank,limit=1] rank run scoreboard players operation @s rank = @a[tag=compare_rank,limit=1] rank
execute as @a[tag=compare_rank,limit=1] if score @s vote = @a[tag=current_rank,limit=1] vote if score @s rank > @a[tag=current_rank,limit=1] rank run scoreboard players operation @s rank = @a[tag=current_rank,limit=1] rank

tag @a remove compare_rank
tag @a remove current_rank

#递归/结束
execute if score $compare_success boolean matches 1 run function dictator:services/setrank2
execute if score $compare_success boolean matches 0 run scoreboard players operation $tmp3 int = $tmp2 int
execute if score $compare_success boolean matches 0 run scoreboard players operation $population int -= $tmp3 int
execute if score $compare_success boolean matches 0 run scoreboard players operation $tmp3 int = $population int
execute if score $compare_success boolean matches 0 if score $current_rank int = $tmp3 int run scoreboard players add $tmp2 int 1
execute if score $compare_success boolean matches 0 if score $current_rank int = $tmp3 int run scoreboard players set $current_rank int 0
execute if score $compare_success boolean matches 0 if score $current_rank int = $tmp3 int run function dictator:services/setrank2
execute if score $compare_success boolean matches 0 if score $current_rank int < $tmp3 int run scoreboard players set $setrank_success boolean 1