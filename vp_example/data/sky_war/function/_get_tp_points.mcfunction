#sky_war:_get_tp_points
# 获取sky_war所有地图传送点的列表
# 占用temp{<loop,int>,<temp_x,int>,<temp_y,int>,<temp_z,int>,<temp_dx,int>,<temp_dy,int>,<temp_dz,int>}
# 输出storage sky_war:io result

# red_point:[116.0d,320.0d,49.5d]
# red_iron_1:[129.0d,320.0d,51.5d]
# red_iron_2:[129.0d,320.0d,52.5d]
# red_shop:[109.0d,320.0d,39.5d]
# blue_point:[-38.0d,320.0d,50.5d]
# blue_iron_1:[-51.0d,320.0d,55.5d]
# blue_iron_2:[-51.0d,320.0d,56.5d]
# blue_shop:[-30.0d,320.0d,42.5d]
# tree_iron_1:[52.0d,301.0d,45.5d]
# tree_iron_2:[4.0d,219.0d,59.5d]
# tree_iron_3:[20.0d,160.0d,14.5d]
# tree_gold_1:[-20.0d,61.0d,29.5d]
# tree_gold_2:[-19.0d,61.0d,29.5d]
# mount_gold_1:[52.0d,4.0d,15.5d]
# mount_gold_2:[71.0d,4.0d,91.5d]
# tree_emerald_1:[27.0d,2.0d,-88.5d]

# 设置相对位置列表
data modify storage sky_war:io result set value [\
	[116.0d,320.0d,49.5d],\
	[-38.0d,320.0d,50.5d]\
]

# 获取基准位置
execute store result score temp_x int run data get storage vp_core:io field_center[0] 10
execute store result score temp_y int run data get storage vp_core:io field_center[1] 10
execute store result score temp_z int run data get storage vp_core:io field_center[2] 10

# 相对位置与基准位置相加
execute store result score loop int run data get storage sky_war:io result
execute if score loop int matches 1.. run function sky_war:shift_tp_points