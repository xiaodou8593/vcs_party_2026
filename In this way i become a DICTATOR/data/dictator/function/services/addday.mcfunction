#又称to_dawn.mcfunction

scoreboard players set $stage int 1
scoreboard players set $current_time int -1
scoreboard players add $day int 1
bossbar set dictator:discuss name [{"color":"gray","text":"第"},{"color":"gray","score":{"name":"$day","objective":"int"}},{"color":"gray","text":"天清晨"},{"color":"black","text":" - 讨论时间剩余"}]
bossbar set dictator:vote name [{"color":"aqua","text":"第"},{"color":"aqua","score":{"name":"$day","objective":"int"}},{"color":"aqua","text":"天白天"},{"color":"black","text":" - 投票时间剩余"}]
bossbar set dictator:discard name [{"color":"dark_blue","text":"第"},{"color":"dark_blue","score":{"name":"$day","objective":"int"}},{"color":"dark_blue","text":"天黑夜"},{"color":"black","text":" - 弃牌时间剩余"}]
data modify storage dictator:pools nightPool set value [{}]
data modify storage dictator:pools nightPoolOpen set value [{}]
tag @a remove dontmove
tag @a remove have_abstained
tag @a remove have_discarded
tag @a remove rnddiscard
tag @a remove punishonce
scoreboard players operation @a discard_times = $discardcount int
gamemode adventure @a[tag=!punished,tag=!op]
execute run tp @a -0.5 135 -9.5
kill @e[type=item,tag=temp_discard_item]
scoreboard players set $gamepause boolean 0