#sky_war:resource_point/init
# 初始化resource_point模块

data modify storage sky_war:io resource_item set value {}
data modify storage sky_war:io resource_base set value ""

scoreboard objectives add resource_cd dummy
scoreboard objectives add resource_timer dummy
scoreboard objectives add max_count dummy

function sky_war:resource_point/_consts

function sky_war:resource_point/_class