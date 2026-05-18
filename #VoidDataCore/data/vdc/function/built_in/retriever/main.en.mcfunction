execute if score retriever.loading _ matches 1 run function vdc:built_in/retriever/find.loadcheck with storage vdc:sys retriever-loads[0]
execute unless data storage vdc:sys retriever-checked[0] run return run scoreboard players reset retriever.loading _
data modify storage vdc:sys retriever-loads set from storage vdc:sys retriever-checked
data remove storage vdc:sys retriever-checked
