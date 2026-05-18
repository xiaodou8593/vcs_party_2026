#dictator:special_items/vote_card/init
# 初始化模块
scoreboard objectives add votecard_carrots minecraft.used:carrot_on_a_stick
scoreboard objectives add tp_trigger trigger

scoreboard players set $tpid_holder tp_trigger 0

forceload add 114514 0 114514 0
setblock 1832225 -64 0 crimson_sign replace
setblock 1832225 -63 0 bedrock replace
setblock 1832226 -64 1 bedrock replace
setblock 1832224 -64 0 bedrock replace
setblock 1832225 -64 -1 bedrock replace