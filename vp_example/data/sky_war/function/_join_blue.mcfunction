#sky_war:_join_blue
# 加入蓝队
# 以玩家为执行者

function vp_core:player_types/gamer/_be
gamemode adventure
scoreboard players set @s sw_team 1
team join blue @s
execute store result score @s sw_pro run random value 0..4
clear @s
function sky_war:_set_items
function sky_war:_back_home