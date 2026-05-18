scoreboard players add ani.golds gc 0
function gc:game/fix_player_not_enough_or_too_many
execute if score state gc matches -1 run return 0
gamemode adventure @a[tag=playing]
gamemode spectator @a[tag=!playing]
scoreboard players set @a[tag=playing] gc.sit 1
scoreboard players set @a[tag=playing, limit=1] gc.sit 0
tp @a[tag=playing, limit=1, scores={gc.sit=0}] 3 -55 5 90 0
tp @a[tag=playing, limit=1, scores={gc.sit=1}] 3 -55 -3 90 0
tp @a[tag=!playing] 3 -50 1 90 0
scoreboard players set money gc 10
execute as @a[tag=playing] run function gc:game/money_set
scoreboard players set round gc 1
scoreboard players set final_win_flag gc 0
function gc:game/reset_round
scoreboard players set state gc 2
