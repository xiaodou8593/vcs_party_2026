## 找到对射表（呃，地图？）
data modify storage _ uuidint set value [I;0,0,0,0]
execute store result storage _ uuidint[0] int 1 run scoreboard players get @s uuid0
execute store result storage _ uuidint[1] int 1 run scoreboard players get @s uuid1
execute store result storage _ uuidint[2] int 1 run scoreboard players get @s uuid2
execute store result storage _ uuidint[3] int 1 run scoreboard players get @s uuid3
    # 执行命令
    function vdc:built_in/retriever/plan.run_cmd.run with storage _
## 