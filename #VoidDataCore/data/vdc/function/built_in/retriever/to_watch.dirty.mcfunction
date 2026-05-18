# 监视器执行
data modify entity @s Owner set from entity @e[tag=vdc.monit,tag=!vdc.watched,limit=1] UUID
tag @e[tag=vdc.monit,tag=!vdc.watched,limit=1] add vdc.watched
tag @s add vdc.under_watch