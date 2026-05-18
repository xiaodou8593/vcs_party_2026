#冒泡排序算法，票数相同则排名相等，0票不计入排名 execute if score $current_rank int matches ..0
#初始化,利用uid获取初始的排序
scoreboard players set @a[tag=punished] vote 0
execute if score $current_rank int matches ..0 run scoreboard players set $current_rank int 0
execute if score $current_rank int matches ..0 run scoreboard players set $compare_rank int 0
execute if score $current_rank int matches ..0 run scoreboard players set $tmp2 int 0
execute if score $current_rank int matches ..0 run execute as @a run scoreboard players operation @s rank = @s uid

#递增要比较的uid等等
function dictator:services/setrank2

#递归/结束
execute if score $setrank_success boolean matches 1 run scoreboard players set $compare_rank int 0
execute if score $setrank_success boolean matches 1 run scoreboard players set $current_rank int 0
execute if score $setrank_success boolean matches 1 run scoreboard players reset @a[scores={vote=..0}] rank
execute if score $setrank_success boolean matches 1 run scoreboard players reset @a[tag=punished] rank
execute if score $setrank_success boolean matches 0 unless score $current_rank int matches -1 run function dictator:services/setrank