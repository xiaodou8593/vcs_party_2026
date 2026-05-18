#execute unless data storage vdc:sys retriever-loads[0] run return 0

## 记分板处理
$scoreboard players set mode _ $(mode)

## 
data modify storage vdc:sys retriever-checked append from storage vdc:sys retriever-loads[0]
data remove storage vdc:sys retriever-loads[0]
$execute unless loaded $(x) 0 $(z) run return run function vdc:built_in/retriever/find.loadcheck with storage vdc:sys retriever-loads[0]
    #
    $execute unless score mode _ matches 2 run forceload remove $(x) $(z) $(x) $(z)
    $execute if score mode _ matches 1..2 as $(target) at @s run function cmd with storage vdc:sys retriever-checked[-1]
    data remove storage vdc:sys retriever-checked[-1]
        # 缺失参数自然会结束递归所以不需要判定。
        function vdc:built_in/retriever/find.loadcheck with storage vdc:sys retriever-loads[0]