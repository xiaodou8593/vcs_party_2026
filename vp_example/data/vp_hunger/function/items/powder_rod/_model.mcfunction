#vp_hunger:items/powder_rod/_model
# 使用临时对象构建数据模板
# 输出数据模板storage vp_hunger:io result

data modify storage vp_hunger:io result set value {bobber_uuid:"", next_clock:0}

data modify storage vp_hunger:io result.bobber_uuid set from storage vp_hunger:io bobber_uuid
execute store result storage vp_hunger:io result.next_clock int 1 run scoreboard players get next_clock int