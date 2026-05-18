tellraw @a {text: "\u6bcf\u4eba\u53d1\u653e2\u91d1\u952d\uff01", color: "green"}
scoreboard players set money gc 2
execute as @a[tag=playing] run function gc:game/money_add
