#sky_war:_init
# 初始化sky_war模块

data modify storage sky_war:io rec set value []

scoreboard objectives add vp_use_sb minecraft.used:minecraft.snowball
scoreboard objectives add vp_drop_item minecraft.custom:minecraft.drop

scoreboard players set 98 int 98

# 初始化子模块
function sky_war:resource_point/init
function sky_war:fireball/init
function sky_war:missile/init