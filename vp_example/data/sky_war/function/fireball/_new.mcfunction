#sky_war:fireball/_new
# 使用数据模板生成实体对象
# 输入数据模板storage sky_war:io input
# 输入执行位置
# 输出 @e[tag=result,limit=1]

tag @e[tag=result] remove result
summon fireball ~ ~ ~ {Tags:["sw_fireball", "result"],ExplosionPower:3b,acceleration_power:0.1d}
execute as @e[tag=result,limit=1] run function sky_war:fireball/set
#execute as @e[tag=result,limit=1] run function sky_war:fireball/set_operation