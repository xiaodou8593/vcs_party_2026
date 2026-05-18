# 监视目标执行
summon ender_pearl 0 0 0 {NoGravity:1b,Tags:["sys","opr","vdc.watcher","new"]}
data modify entity @e[limit=1,tag=new] Owner set from entity @s UUID
tag @s add vdc.under_watch
scoreboard players operation @e[limit=1,tag=new] vdc.rtvr.plan = @s vdc.rtvr.plan
tag @e remove new