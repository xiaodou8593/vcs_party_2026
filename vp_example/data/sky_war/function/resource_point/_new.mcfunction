#sky_war:resource_point/_new
# 使用数据模板生成实体对象
# 输入数据模板storage sky_war:io input
# 输入执行位置
# 输出 @e[tag=result,limit=1]

tag @e[tag=result] remove result
summon marker ~ ~ ~ {Tags:["sw_resource_point", "sw_modular", "result"],CustomName:"sw_resource_point"}
execute as @e[tag=result,limit=1] run function sky_war:resource_point/set
execute as @e[tag=result,limit=1] run function sky_war:resource_point/set_operation