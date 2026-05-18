#CMD4440001:dictator  CMD4440002:jester  CMD4440003:revolutionist  CMD4440004:noble  CMD4440005:assassin  CMD4440006:clergy  CMD4440007:crowd  CMD4440008:vote  CMD4440009:abstain
###获胜判定
##民众(弄臣看独裁者)
scoreboard players set $crowdwin boolean 1
execute unless entity @a[team=crowd] run scoreboard players set $crowdwin boolean 0
##贵族
execute if entity @a[team=noble,scores={rank=2}] if entity @a[team=noble,scores={rank=3..}] run scoreboard players set $noblewin boolean 1
##独裁者
execute as @a[team=dictator] at @s if score @s rank matches 1 unless entity @a[distance=0.0001..,scores={rank=1}] run tag @s add dictatorwinner
execute as @a[tag=dictatorwinner] if entity @s run scoreboard players set $dictatorwin boolean 1
##革命家
function dictator:services/findmaxrank
#倒一判定
execute if data storage dictator:pools revolutionist{stage:0} as @a[team=revolutionist] if score @s rank = $maxrank int run data modify storage dictator:pools revolutionist.stage set value 1
#倒二判定
scoreboard players remove $maxrank int 1
execute if data storage dictator:pools revolutionist{stage:1} as @a[team=revolutionist] if score @s rank = $maxrank int run scoreboard players set $revolutionistwin boolean 1
##神职者
function dictator:services/findmaxvote
scoreboard players remove $maxvote int 1
execute if entity @a[team=clergy] as @a[tag=!punished] unless score @s vote < $maxvote int run scoreboard players set $clergywin boolean 1
execute if entity @a[team=clergy] as @a[tag=!punished] if score @s vote < $maxvote int run scoreboard players set $clergywin boolean 0
##暗杀者
execute if score $dictatorwin boolean matches 1 as @a[team=assassin] if score @s vote matches 0 run tag @s add assassinwinner
execute if score $revolutionistwin boolean matches 1 as @a[team=assassin] if score @s vote matches 0 run tag @s add assassinwinner
execute if score $clergywin boolean matches 1 as @a[team=assassin] if score @s vote matches 0 run tag @s add assassinwinner
execute as @a[tag=assassinwinner] if entity @s run scoreboard players set $assassinwin boolean 1
###优先级排序
execute if score $dictatorwin boolean matches 1 run scoreboard players set $noblewin boolean 0

execute if score $revolutionistwin boolean matches 1 run scoreboard players set $dictatorwin boolean 0
execute if score $revolutionistwin boolean matches 1 run scoreboard players set $noblewin boolean 0

execute if score $clergywin boolean matches 1 run scoreboard players set $revolutionistwin boolean 0
execute if score $clergywin boolean matches 1 run scoreboard players set $dictatorwin boolean 0
execute if score $clergywin boolean matches 1 run scoreboard players set $noblewin boolean 0

execute if score $assassinwin boolean matches 1 run scoreboard players set $clergywin boolean 0
execute if score $assassinwin boolean matches 1 run scoreboard players set $revolutionistwin boolean 0
execute if score $assassinwin boolean matches 1 run scoreboard players set $dictatorwin boolean 0

###各大阵营胜利动画
#暗杀者、贵族
execute if score $assassinwin boolean matches 1 run function dictator:services/aboutgameend/assassinwin
#神职者
execute if score $clergywin boolean matches 1 run function dictator:services/aboutgameend/clergywin
#革命家
execute if score $revolutionistwin boolean matches 1 run function dictator:services/aboutgameend/revolutionistwin
#独裁者、弄臣
execute if score $dictatorwin boolean matches 1 run function dictator:services/aboutgameend/dictatorwin
#贵族
execute if score $noblewin boolean matches 1 run function dictator:services/aboutgameend/noblewin
#民众
execute if score $crowdwin boolean matches 1 if score $ban_crowd boolean matches 0 run function dictator:services/aboutgameend/crowdwin
#无人获胜
execute if score $crowdwin boolean matches 1 if score $ban_crowd boolean matches 1 run function dictator:services/aboutgameend/nowinner
execute if score $crowdwin boolean matches 0 if score $clergywin boolean matches 0 if score $revolutionistwin boolean matches 0 if score $dictatorwin boolean matches 0 if score $noblewin boolean matches 0 if score $assassinwin boolean matches 0 run function dictator:services/aboutgameend/nowinner

tellraw @a {"text": "\u00a76结算完毕！二十秒后游戏结束！"}