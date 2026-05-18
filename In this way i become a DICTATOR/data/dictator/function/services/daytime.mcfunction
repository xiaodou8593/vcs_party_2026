execute if score $current_time int matches ..-1 run time set day
execute if score $current_time int matches ..-1 run title @a title {"text": "\u00a7b白天\u00a7r到了"}
execute if score $current_time int matches ..-1 unless score $day int matches 1 run title @a subtitle {"text": "对想增/减票数的玩家右键\u00a7a投票\u00a7r/\u00a7c弃票\u00a7r卡,右键空气视为对自己"}
execute if score $current_time int matches -1 if score $day int matches 1 run title @a subtitle {"text": "用\u00a7a投票\u00a7r卡对想\u00a7a投票\u00a7r的玩家右键，今天只\u00a7a投票\u00a7r!"}

execute if score $current_time int matches ..-1 run scoreboard players operation $current_time int = $vote_time int
execute if score $current_time int matches 0 run scoreboard players add $stage int 1
#如果所有人都已经投票就把时间基本清空
execute unless score $current_time int matches 0 unless entity @a[tag=!have_voted,gamemode=!spectator] run scoreboard players set $current_time int 1
#在暂停之前先列举出玩家的投票情况
execute unless score $gamepause boolean matches 1 if score $current_time int matches 0 run function dictator:services/votedisplay
#暂停给其他重要过场留下空间
execute if score $current_time int matches 0 run scoreboard players set $gamepause boolean 1
execute if score $current_time int matches 0 as @a if data entity @s Inventory[{id:"minecraft:carrot_on_a_stick"}].components."minecraft:custom_data"{cardtype:8} run function dictator:services/randomvote
execute if score $current_time int matches 0 as @a if data entity @s Inventory[{id:"minecraft:carrot_on_a_stick"}].components."minecraft:custom_data"{cardtype:9} run function dictator:services/randomvote
execute unless score $day int matches 5.. if score $current_time int matches 0 run tellraw @a {"text": "\u00a76结算中...五秒后进行下一阶段"}
#第五天
execute if score $day int matches 5.. if score $current_time int matches 0 run tellraw @a {"text": "\u00a76胜利者结算中..."}
execute if score $day int matches 5.. if score $current_time int matches 0 run function dictator:services/aboutgameend/team
#暂停解除
execute unless score $day int matches 5.. if score $current_time int matches 0 run schedule function dictator:services/to_night 5s
execute if score $current_time int matches 0 run scoreboard players set $current_time int -1