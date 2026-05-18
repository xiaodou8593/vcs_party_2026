tellraw @a {text: "[\u6cd5\u5b98] \u6211\u4e0d\u8981\u8d25\u8005\u7684\u94b1\uff0c\u62ff\u53bb\uff01", color: "gold"}
execute if score loser gc matches 0 run function gc:game/return_back_to_loser/nested_execute_0
execute if score loser gc matches 1 run function gc:game/return_back_to_loser/nested_execute_1
execute as @a[tag=playing] if score @s gc.sit = loser gc run function gc:game/money_add
