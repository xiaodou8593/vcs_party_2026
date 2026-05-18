## 重新骑乘
tag @s add temp
    execute as @e[tag=avatar,tag=sqsp] if score @s avatar_id = @p[tag=temp] uid run ride @p[tag=temp] mount @s
tag @s remove temp
## 行为
