execute in overworld run forceload add -1 -1 1 1
kill @e[tag=gc.global]
difficulty peaceful
scoreboard objectives add gc dummy
scoreboard players set #0 gc 0
scoreboard players set #1 gc 1
scoreboard players set #2 gc 2
scoreboard players set #3 gc 3
scoreboard players set #5 gc 5
scoreboard players set #8 gc 8
scoreboard players set #9 gc 9
scoreboard players set #-1 gc -1
scoreboard players set #10 gc 10
scoreboard players set #13 gc 13
scoreboard players set #15 gc 15
scoreboard players set #20 gc 20
scoreboard players set #1000 gc 1000
scoreboard players set #-1000 gc -1000
scoreboard players set #100 gc 100
scoreboard objectives add gc.sit dummy
scoreboard objectives add gc.money_thrown dummy
scoreboard objectives add gc.money_thrown.trigger dropped:gold_ingot
scoreboard objectives add gc.sidebar dummy
scoreboard objectives add gc.money dummy
scoreboard objectives add gc.leave_game custom:leave_game
scoreboard players set initial_judge_patience gc 150
scoreboard players set max_judge_patience gc 300
scoreboard players set initial_countdown gc 400
scoreboard players set robbery_ratio gc 500
scoreboard players set next_round_delay gc 40
scoreboard players set comfort_delay gc 60
scoreboard players set modify_money_delay gc 60
scoreboard players set judge_patience_addition gc 30
scoreboard players set DEAD_ZONE gc 100
scoreboard players set SENS gc 5
scoreboard players set MAX_ANGLE gc 25000
scoreboard players set MAX_ANGLE_NEG gc -25000
scoreboard players set STIFF gc 25
scoreboard players set DAMP gc 75
scoreboard players set BOUNCE gc 600
scoreboard players set IMPACT gc 800
scoreboard players set IMPACT_RANDOM_FLOATING_MIN gc 800
scoreboard players set IMPACT_RANDOM_FLOATING_MAX gc 1000
scoreboard players operation IMPACT_RANDOM_FLOATING_RANGE gc = IMPACT_RANDOM_FLOATING_MAX gc
scoreboard players operation IMPACT_RANDOM_FLOATING_RANGE gc -= IMPACT_RANDOM_FLOATING_MIN gc
execute unless score state gc matches 0.. run function gc:__load__/nested_execute_0
function gc:starter/__new__
say gamecore loaded
time set 12800
data modify storage gc:data text.scale_left set value {translate: "\u91d1\u952d \u00d7 %s", with: [{score: {name: "scale_left", objective: "gc"}}]}
data modify storage gc:data text.scale_right set value {translate: "\u91d1\u952d \u00d7 %s", with: [{score: {name: "scale_right", objective: "gc"}}]}
scoreboard players add ani.golds gc 0
bossbar add judge_patience_bar "\u6cd5\u5b98\u6ee1\u610f\u5ea6"
bossbar set judge_patience_bar color red
bossbar set judge_patience_bar style notched_6
bossbar set judge_patience_bar max 300
bossbar set judge_patience_bar value 0
bossbar set judge_patience_bar visible true
function gc:ani/hide_bar
setworldspawn 33 -15 58
spawnpoint @a 33 -15 58
