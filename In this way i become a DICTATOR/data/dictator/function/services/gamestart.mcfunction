schedule clear dictator:time/exec_per_sec
data modify storage dictator:io temp_state set value "running"
clear @a
gamemode adventure @a[tag=!op]
scoreboard objectives setdisplay sidebar vote_display
scoreboard players set @a vote 0
scoreboard players set @a vote_display 0
scoreboard players set $gamestart boolean 1
scoreboard players set $stage int 1
scoreboard players set $day int 1
scoreboard players set $current_time int -1
bossbar set dictator:discuss name [{"color":"gray","text":"第"},{"color":"gray","score":{"name":"$day","objective":"int"}},{"color":"gray","text":"天清晨"},{"color":"black","text":" - 讨论时间剩余"}]
bossbar set dictator:vote name [{"color":"aqua","text":"第"},{"color":"aqua","score":{"name":"$day","objective":"int"}},{"color":"aqua","text":"天白天"},{"color":"black","text":" - 投票时间剩余"}]
bossbar set dictator:discard name [{"color":"dark_blue","text":"第"},{"color":"dark_blue","score":{"name":"$day","objective":"int"}},{"color":"dark_blue","text":"天黑夜"},{"color":"black","text":" - 弃牌时间剩余"}]
execute as @a at @s run playsound entity.experience_orb.pickup player @s
team join ingame @a
execute as @a run function dictator:special_items/card_identify
function dictator:time/exec_per_sec
tp @a -0.5 135 -9.5