#sky_war:resource_point/main
# sky_war:resource_point/tick调用
# 实体对象主程序

function sky_war:resource_point/_get
scoreboard players remove resource_timer int 1
execute if score resource_timer int matches ..0 at @s run function sky_war:resource_point/summon_item
function sky_war:resource_point/_store