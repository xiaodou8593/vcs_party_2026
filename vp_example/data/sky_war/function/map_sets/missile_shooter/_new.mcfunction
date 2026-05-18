#sky_war:map_sets/missile_shooter/_new
# 使用数据模板生成实体对象
# 输入数据模板storage sky_war:io input
# 输入执行位置
# 输出entity @e[tag=result,limit=1]

tag @e[tag=result] remove result
summon text_display ~ ~ ~ {Tags:["sw_missile_shooter", "result"],CustomName:"sw_missile_shooter",billboard:"center",brightness:{sky:15,block:15},transformation:{right_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[2.0f,2.0f,2.0f],left_rotation:[0.0f,0.0f,0.0f,1.0f],translation:[0.0f,0.0f,0.0f]}}
execute as @e[tag=result,limit=1] run function sky_war:map_sets/missile_shooter/set
execute as @e[tag=result,limit=1] run function sky_war:map_sets/missile_shooter/set_operation