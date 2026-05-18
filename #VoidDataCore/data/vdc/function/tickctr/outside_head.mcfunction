function #vdc:tick/outside_head
execute store result storage : time long 1 run scoreboard players add time sys 1
execute store result score time _ run time query gametime
#tellraw @a ["-OTHD-",{score:{objective:"sys",name:"time"}},"  -TICK-",{score:{objective:"_",name:"time"}}]

