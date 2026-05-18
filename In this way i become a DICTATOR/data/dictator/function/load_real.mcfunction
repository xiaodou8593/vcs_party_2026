execute run function dictator:uninstall
#游戏状态设置为未开始
scoreboard players set $gamestart boolean 0
#清理所有schedule
schedule clear dictator:services/to_daytime
schedule clear dictator:services/to_night
schedule clear dictator:services/addday
#标签清理tag @a remove 
tag @a remove givinguid
tag @a remove have_voted
tag @a remove have_abstained
tag @a remove have_discarded
tag @a remove punished
tag @a remove rnddiscard
tag @a remove punishonce
tag @a remove compare_rank
tag @a remove current_rank
tag @a remove compared
tag @a remove rankfind
tag @a remove rankfinded
tag @a remove votefind
tag @a remove votefinded
tag @a remove dictatorwinner
tag @a remove assassinwinner
tag @a remove 1st
tag @a remove 2nd
tag @a remove 3rd
#退队
team leave @a

#改游戏模式
gamemode adventure @a[tag=!op]
#清理卡片
clear @a carrot_on_a_stick
#清理规则书
clear @a written_book[custom_data={melon_rule_book:true}]
#给规则
execute as @a run function dictator:special_items/rule_book
#重置惩罚次数
scoreboard players reset @a punishment
#重置票数
scoreboard players reset @a vote
scoreboard players reset @a vote_display
#弃牌次数
scoreboard players set @a discard_times 0
#重置uid
scoreboard players set @a uid 0
#重置排名
scoreboard players set @a rank 0
#时间设置
time set day
#清理不必要的实体
kill @e[type=!player,type=!marker,tag=]
kill @e[type=item_display,tag=aj.global.entity]
kill @e[type=item_display,tag=scale]
kill @e[type=item_display,tag=scale_right_plate]
kill @e[type=item_display,tag=scale_left_plate]

#清理侧边栏
scoreboard objectives setdisplay sidebar
#队伍加载
team remove assassin
team remove revolutionist
team remove clergy
team remove crowd
team remove dictator
team remove jester
team remove noble
team remove ingame
team add dictator {"color":"dark_purple","text":"独裁者"}
team add jester {"color":"light_purple","text":"弄臣"}
team add revolutionist {"color":"gold","text":"革命家"}
team add noble {"color":"aqua","text":"贵族"}
team add assassin {"color":"dark_gray","text":"暗杀者"}
team add clergy {"color":"green","text":"神职者"}
team add crowd {"color":"#8a5e06","text":"民众"}
team modify dictator prefix {"color":"dark_purple","text":"[独裁者]"}
team modify jester prefix {"color":"light_purple","text":"[弄臣]"}
team modify revolutionist prefix {"color":"gold","text":"[革命家]"}
team modify noble prefix {"color":"aqua","text":"[贵族]"}
team modify assassin prefix {"color":"dark_gray","text":"[暗杀者]"}
team modify clergy prefix {"color":"green","text":"[神职者]"}
team modify crowd prefix {"color":"#8a5e06","text":"[民众]"}
team add ingame
team modify ingame friendlyFire false
#防止死人
team join ingame @a
#潜影盒黑科技
setblock 0 -64 0 gray_shulker_box
#生成世界实体（暂时没用）
#tellraw以及物品存储池
data modify storage dictator:pools daytimePool set value [{}]
data modify storage dictator:pools nightPool set value [{}]
data modify storage dictator:pools nightPoolOpen set value [{}]
#胜利结算存储
data modify storage dictator:pools revolutionist set value {stage:0}

#计分板加载
#进程相关
scoreboard objectives add carrot_stick minecraft.used:minecraft.carrot_on_a_stick
scoreboard objectives add int dummy
scoreboard objectives add boolean dummy
#玩家移动相关
scoreboard objectives add moving dummy
scoreboard objectives add moving1 custom:walk_one_cm
scoreboard objectives add moving2 custom:sprint_one_cm
scoreboard objectives add moving3 custom:fly_one_cm
scoreboard objectives add moving4 custom:climb_one_cm
scoreboard objectives add moving5 custom:swim_one_cm
scoreboard objectives add moving6 custom:crouch_one_cm
scoreboard objectives add moving7 custom:walk_on_water_one_cm
scoreboard objectives add moving8 custom:walk_under_water_one_cm
#弃牌相关
scoreboard objectives add discard_times dummy
#投票相关
scoreboard objectives add vote_display dummy {"text": "\u00a76--票数排名--"}
scoreboard objectives add vote dummy
#排名相关
scoreboard objectives add rank dummy
#玩家在游戏中的id
scoreboard objectives add uid dummy
#检测玩家手持何种卡牌
scoreboard objectives add selected_cardtype dummy
#检测玩家是否乱丢卡片
scoreboard objectives add throwcard minecraft.dropped:minecraft.carrot_on_a_stick
#惩罚不听话的玩家
scoreboard objectives add punishment minecraft.dropped:minecraft.carrot_on_a_stick
#这个计分板已经加载，用于结算玩家分数
scoreboard objectives add score dummy {"text": "\u00a76--玩家分数--"}
#scoreboard objectives setdisplay sidebar score
#游戏进程相关
scoreboard players set $gamepause boolean 0
scoreboard players set $stage int 0
scoreboard players set $day int 0
scoreboard players set $current_time int 0
scoreboard players set $gt int 0
scoreboard players set $discardcount int 0
scoreboard players set $tmp int 0
scoreboard players set $success_rnd_discard boolean 0
scoreboard players set $population int 0
scoreboard players set $population_constant int 0
#游戏排名相关
scoreboard players set @a vote 0
scoreboard players set $current_rank int 0
scoreboard players set $compare_rank int 0
scoreboard players set $compare_success boolean 0
scoreboard players set $setrank_success boolean 0
scoreboard players set $tmp2 int 0
scoreboard players set $tmp3 int 0
#结算胜利相关
scoreboard players set $dictatorwin boolean 0
scoreboard players set $revolutionistwin boolean 0
scoreboard players set $clergywin boolean 0
scoreboard players set $noblewin boolean 0
scoreboard players set $assassinwin boolean 0
scoreboard players set $crowdwin boolean 0
scoreboard players set $maxrank int 0
scoreboard players set $maxvote int 0

#设置(初始化)
function dictator:settings/discuss_medium
function dictator:settings/vote_medium
function dictator:settings/discard_medium
function dictator:settings/ban_crowd_on

#boss条加载
#短时60s；中时180s；长时300s
bossbar add dictator:discuss [{"color":"gray","text":"第"},{"color":"gray","score":{"name":"$day","objective":"int"}},{"color":"gray","text":"天清晨"},{"color":"black","text":" - 讨论时间剩余"}]
bossbar add dictator:vote [{"color":"aqua","text":"第"},{"color":"aqua","score":{"name":"$day","objective":"int"}},{"color":"aqua","text":"天白天"},{"color":"black","text":" - 投票时间剩余"}]
bossbar add dictator:discard [{"color":"dark_blue","text":"第"},{"color":"dark_blue","score":{"name":"$day","objective":"int"}},{"color":"dark_blue","text":"天黑夜"},{"color":"black","text":" - 弃牌时间剩余"}]
bossbar set dictator:discuss visible false
bossbar set dictator:vote visible false
bossbar set dictator:discard visible false
bossbar set dictator:discuss style progress
bossbar set dictator:vote style progress
bossbar set dictator:discard style progress
bossbar set dictator:discuss color white
bossbar set dictator:vote color green
bossbar set dictator:discard color blue
bossbar set dictator:discuss players @a
bossbar set dictator:vote players @a
bossbar set dictator:discard players @a
bossbar set dictator:discuss max 180
bossbar set dictator:vote max 180
bossbar set dictator:discard max 180

#浮空字加载
kill @e[type=armor_stand,tag=float_text]
execute positioned 1.5 -58.5 5.5 run summon armor_stand ~ ~ ~ {CustomName:[{"color":"gray","text":"\u00a7k|"},{"color":"green","text":"\u00a7r背"},{"color":"gold","text":"景"},{"color":"dark_aqua","text":"故"},{"color":"dark_purple","text":"事"},{"obfuscated":true,"color":"gray","text":"|"}],CustomNameVisible:true,Invisible:true,Marker:true,Tags:["float_text"]}
execute positioned 17.5 -58.5 5.5 run summon armor_stand ~ ~ ~ {CustomName:[{"color":"gray","text":"\u00a7k|"},{"color":"green","text":"\u00a7r游"},{"color":"gold","text":"戏"},{"color":"dark_aqua","text":"规"},{"color":"dark_purple","text":"则"},{"obfuscated":true,"color":"gray","text":"|"}],CustomNameVisible:true,Invisible:true,Marker:true,Tags:["float_text"]}
execute positioned -14.5 -58.5 5.5 run summon armor_stand ~ ~ ~ {CustomName:[{"color":"gray","text":"\u00a7k|"},{"color":"green","text":"\u00a7r游"},{"color":"gold","text":"戏"},{"color":"dark_aqua","text":"设"},{"color":"dark_purple","text":"置"},{"obfuscated":true,"color":"gray","text":"|"}],CustomNameVisible:true,Invisible:true,Marker:true,Tags:["float_text"]}
execute positioned -3.5 138 31.5 run summon armor_stand ~ ~ ~ {Invisible:true,Marker:true,Tags:["1st"],Rotation:[180.0f,0.0f]}
execute positioned -0.5 137 31.5 run summon armor_stand ~ ~ ~ {Invisible:true,Marker:true,Tags:["2nd"],Rotation:[180.0f,0.0f]}
execute positioned -6.5 136 31.5 run summon armor_stand ~ ~ ~ {Invisible:true,Marker:true,Tags:["3rd"],Rotation:[180.0f,0.0f]}


#其他事项
execute run tellraw @a ["",{"color":"#10a81b","text":"本游戏灵感来源："},{"underlined":true,"color":"#e6e609","text":"https://zhuanlan.zhihu.com/p/259877120","click_event":{"action":"open_url","url":"https://zhuanlan.zhihu.com/p/259877120"},"hover_event":{"action":"show_text","value":"查看源网页"}}]

#时间
time set day

#tp到大厅
#execute run tp @a 1.5 -60 5.5