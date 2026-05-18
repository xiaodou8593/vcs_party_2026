#sky_war:missile/_new
# 使用数据模板生成实体对象
# 输入数据模板storage sky_war:io input
# 输入执行位置
# 输出 @e[tag=result,limit=1]

tag @e[tag=result] remove result
execute as 0-0-0-0-0 run function vp_core:utils/firework_shooter/_run
execute as @e[tag=result,limit=1] run function sky_war:missile/set
execute as @e[tag=result,limit=1] run function sky_war:missile/set_operation