#不同阶段检测
#清晨
execute unless score $gamepause boolean matches 1 if score $gamestart boolean matches 1 if score $stage int matches 1 run function dictator:services/dawn
#白天
execute unless score $gamepause boolean matches 1 if score $gamestart boolean matches 1 if score $stage int matches 2 run function dictator:services/daytime
#黑夜暂停时候把玩家tp到弃牌洞
execute if score $stage int matches 4.. if score $gamepause boolean matches 1 if score $current_time int matches -1 as @a[tag=!punished] at @s run function dictator:services/aboutdiscard/lookatdiscardcave
#黑夜
execute unless score $gamepause boolean matches 1 if score $gamestart boolean matches 1 if score $stage int matches 3 run function dictator:services/night

#低于0票者设置为0票
execute unless score $gamepause boolean matches 1 as @a if score @s vote matches ..-1 run scoreboard players set @s vote 0

#人数检测
execute unless score $gamepause boolean matches 1 store result score $population int run team list ingame
execute unless score $gamepause boolean matches 1 run scoreboard players operation $population_constant int = $population int
execute if score $gamestart boolean matches 1 if score $population int matches ..1 unless score $day int matches 5 unless score $stage int matches 2 unless score $current_time int matches ..0 run function dictator:services/gamestop

#防丢卡检测
execute as @a run function dictator:services/throw_give_back

#卡类型检测
execute if score $gamestart boolean matches 1 as @a store result score @s selected_cardtype if data entity @s SelectedItem{id:"minecraft:carrot_on_a_stick"}.components.minecraft:custom_data.cardtype run data get entity @s SelectedItem.components.minecraft:custom_data.cardtype 1.0
execute if score $gamestart boolean matches 1 as @a store result score @s selected_cardtype unless data entity @s SelectedItem{id:"minecraft:carrot_on_a_stick"}.components.minecraft:custom_data.cardtype run scoreboard players set @s selected_cardtype 0

#右键钓竿检测
#CMD4440001:dictator  CMD4440002:jester  CMD4440003:revolutionist  CMD4440004:noble  CMD4440005:assassin  CMD4440006:clergy  CMD4440007:crowd  CMD4440008:vote  CMD4440009:abstain
execute unless score $gamepause boolean matches 1 as @a if score @s carrot_stick matches 1.. if score @s selected_cardtype matches 1..7 at @s run function dictator:services/discard
execute unless score $gamepause boolean matches 1 as @a if score @s carrot_stick matches 1.. if score @s selected_cardtype matches 8 at @s run function dictator:services/votesomeone
execute unless score $gamepause boolean matches 1 as @a if score @s carrot_stick matches 1.. if score @s selected_cardtype matches 9 at @s run function dictator:services/abstainsomeone

#bossbar控制
execute unless score $gamepause boolean matches 1 run function dictator:services/bossbar

#无敌效果
effect give @a[team=ingame] resistance infinite 4 true

#被惩罚者效果(防止卡游戏)
tag @a[tag=punished] add have_voted
tag @a[tag=punished] add have_discarded
scoreboard players set @a[tag=punished] vote 0
scoreboard players reset @a[tag=punished] vote_display


#当天应弃置几张牌检测
execute if score $day int matches 1 run scoreboard players set $discardcount int 2
execute if score $day int matches 2 run scoreboard players set $discardcount int 1
execute if score $day int matches 3 run scoreboard players set $discardcount int 2
execute if score $day int matches 4 run scoreboard players set $discardcount int 1

#是否移动检测
execute as @a run function dictator:services/ifmoving

#tp名次靠前的玩家
execute as @e[type=armor_stand,tag=1st] at @s if entity @a[tag=1st,distance=1.5..] run tp @a[tag=1st,distance=1.5..] @s
execute as @e[type=armor_stand,tag=2nd] at @s if entity @a[tag=2nd,distance=1.5..] run tp @a[tag=2nd,distance=1.5..] @s
execute as @e[type=armor_stand,tag=3rd] at @s if entity @a[tag=3rd,distance=1.5..] run tp @a[tag=2nd,distance=1.5..] @s

#重置所有人的胡萝卜钓竿检测
scoreboard players reset @a carrot_stick

#return标记重置
tag @a remove return