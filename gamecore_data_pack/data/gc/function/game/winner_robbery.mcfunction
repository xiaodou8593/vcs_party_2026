execute as @a[tag=playing] if score @s gc.sit = loser gc run scoreboard players operation #robbered_money_processor gc = @s gc.money
execute unless score robbery_ratio gc matches 1..1000 run tellraw @a {text: "\u975e\u6cd5\u7684\u62a2\u52ab\u6bd4\u4f8b\uff1a%s\uff0c\u9884\u671f\u5e94\u5f53\u57281\u2030\u52301000\u2030\u4e4b\u95f4", with: [{score: {name: "robbery_ratio", objective: "gc"}}], color: "yellow"}
scoreboard players operation #robbered_money_processor gc *= robbery_ratio gc
execute store result score money gc run scoreboard players operation #robbered_money_processor gc /= #1000 gc
execute as @a[tag=playing] if score @s gc.sit = loser gc run function gc:game/money_remove
execute as @a[tag=playing] unless score @s gc.sit = loser gc run function gc:game/money_add
tellraw @a {text: "[\u6cd5\u5b98] \u8d25\u8005\u8981\u628a\u4e00\u534a\u8d44\u4ea7\u8d54\u7ed9\u80dc\u8005\uff01\u80dc\u8005\u7684\u94b1\u6211\u5c31\u7b11\u7eb3\u4e86\uff0c\u54c8\u54c8\u54c8\uff01", color: "gold"}
execute if score loser gc matches 1 run scoreboard players set scale_left gc 0
execute if score loser gc matches 0 run scoreboard players set scale_right gc 0
