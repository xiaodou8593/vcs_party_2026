particle minecraft:block{block_state: "minecraft:gold_block"} ~ ~-6 ~ 0.4 0.4 0.6 0.5 200 force
scoreboard players add ani.golds gc 1
execute if score ani.golds gc matches 21.. run scoreboard players set ani.golds gc 1
execute if score ani.golds gc matches 1..10 run return run function gc:ani/golds/nested_return_0
execute if score ani.golds gc matches 11 run function gc:ani/golds/nested_execute_10
execute if score ani.golds gc matches 12 run function gc:ani/golds/nested_execute_11
execute if score ani.golds gc matches 13 run function gc:ani/golds/nested_execute_12
execute if score ani.golds gc matches 14 run function gc:ani/golds/nested_execute_13
execute if score ani.golds gc matches 15 run function gc:ani/golds/nested_execute_14
execute if score ani.golds gc matches 16 run function gc:ani/golds/nested_execute_15
execute if score ani.golds gc matches 17 run function gc:ani/golds/nested_execute_16
execute if score ani.golds gc matches 18 run function gc:ani/golds/nested_execute_17
execute if score ani.golds gc matches 19 run function gc:ani/golds/nested_execute_18
execute if score ani.golds gc matches 20 run function gc:ani/golds/nested_execute_19
