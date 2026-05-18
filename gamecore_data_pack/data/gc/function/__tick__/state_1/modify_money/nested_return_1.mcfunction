tellraw @a {text: "\u7a81\u7136\u6b7b\u4ea1\u6a21\u5f0f\uff01\u6bcf\u4eba\u6263\u96642\u91d1\u952d\uff01", color: "red"}
scoreboard players set money gc 2
execute as @a[tag=playing] run function gc:game/money_remove
