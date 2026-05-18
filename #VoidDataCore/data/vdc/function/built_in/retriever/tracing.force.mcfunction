tag @s remove vdc.monit.online
execute on passengers if entity @s[type=ender_pearl] on vehicle run tag @s add vdc.monit.online
#
execute if entity @s[tag=vdc.monit.online] run return 1
    #  else
    summon ender_pearl ~ ~ ~ {NoGravity:true,Tags:["sys","chunkloader","new"]}
    data modify entity @n[tag=new] Owner set from entity @p UUID
    ride @n[tag=new] mount @s
    tag @e[tag=new] remove new