#清理计分板
scoreboard objectives remove carrot_stick
scoreboard objectives remove punishment
scoreboard objectives remove boolean
#scoreboard objectives remove int
scoreboard objectives remove vote
scoreboard objectives remove vote_display
scoreboard objectives remove moving
scoreboard objectives remove moving1
scoreboard objectives remove moving2
scoreboard objectives remove moving3
scoreboard objectives remove moving4
scoreboard objectives remove moving5
scoreboard objectives remove moving6
scoreboard objectives remove moving7
scoreboard objectives remove moving8
scoreboard objectives remove discard_times
scoreboard objectives remove selected_cardtype
scoreboard objectives remove throwcard
scoreboard objectives remove rank
scoreboard objectives remove uid


#清理队伍
team remove assassin
team remove revolutionist
team remove clergy
team remove crowd
team remove dictator
team remove jester
team remove noble
team remove ingame

#清理boss条
bossbar remove dictator:discuss
bossbar remove dictator:vote
bossbar remove dictator:discard

#结束强制加载
forceload remove 0 0 0 0

#离开游戏场地
#execute run tp @a 1.5 -60 5.5
##上面那个是游戏的大厅位置，填写主大厅位置捏~ 

#清理所有schedule
schedule clear dictator:services/to_daytime
schedule clear dictator:services/to_night
schedule clear dictator:services/addday

#标签清理
tag @a remove have_abstained
tag @a remove have_discarded
tag @a remove punished
tag @a remove rnddiscard
tag @a remove punishonce
tag @a remove 1st
tag @a remove 2nd
tag @a remove 3rd
tag @a remove have_voted
tag @a remove have_discarded
tag @a remove have_abstained
#退队
team leave @a


#改游戏模式
gamemode adventure @a[tag=!op]
#清理卡片
clear @a carrot_on_a_stick
#重置惩罚次数
scoreboard players reset @a punishment
#重置票数
scoreboard players reset @a vote
scoreboard players reset @a vote_display
#弃牌次数
scoreboard players set @a discard_times 0
#时间设置
time set day
#清理侧边栏
scoreboard objectives setdisplay sidebar

