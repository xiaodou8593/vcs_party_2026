#sky_war:game_timer
# sky_war:running调用

execute store result score temp_seconds int store result bossbar minecraft:sw_timer value run scoreboard players remove sw_timer int 1
execute store result score temp_minutes int run scoreboard players operation temp_seconds int /= 2 int
scoreboard players operation temp_minutes int /= 60 int
scoreboard players operation temp_seconds int %= 60 int
bossbar set minecraft:sw_timer name ["",{"text":"[sky_war] ","color":"dark_purple","bold":true},{"text":"距离结束还剩: ", "color":"gray"},{"score":{"name":"temp_minutes","objective":"int"}},{"text":"分"},{"score":{"name":"temp_seconds","objective":"int"}},{"text":"秒"}]