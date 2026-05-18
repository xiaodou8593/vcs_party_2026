execute if score $current_time int matches ..-1 run time set 0t
execute if score $current_time int matches ..-1 run title @a title {"text": "\u00a77清晨\u00a7r到了"}
execute if score $current_time int matches ..-1 run title @a subtitle {"text": "自由讨论吧"}
execute if score $current_time int matches ..-1 run scoreboard players operation $current_time int = $discuss_time int
execute if score $current_time int matches 0 run scoreboard players add $stage int 1
#暂停给其他重要过场留下空间
execute if score $current_time int matches 0 run scoreboard players set $gamepause boolean 1

#暂停解除
execute if score $current_time int matches 0 run schedule function dictator:services/to_daytime 1t
execute if score $current_time int matches 0 run scoreboard players set $current_time int -1