#sky_war:map_sets/chest/_new
# 使用数据模板生成实体对象
# 输入数据模板storage sky_war:io input
# 输入执行位置
# 输入执行朝向
# 输出entity @e[tag=result,limit=1]

tag @e[tag=result] remove result
summon marker ~ ~ ~ {Tags:["sw_chest", "result"],CustomName:"sw_chest"}
execute as @e[tag=result,limit=1] run function sky_war:map_sets/chest/set
execute as @e[tag=result,limit=1] run function sky_war:map_sets/chest/set_operation