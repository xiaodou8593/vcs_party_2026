#vp_hunger:_get_tp_points
# 获取vp_hunger所有地图传送点的列表
# 占用temp{<loop,int>,<temp_x,int>,<temp_y,int>,<temp_z,int>,<temp_dx,int>,<temp_dy,int>,<temp_dz,int>}
# 输出storage vp_hunger:io result

# 获取结构前缀
data modify storage vp_hunger:io temp_prefix set from storage vp_hunger:io list_prefixs[0]

# seed_0设置相对位置列表
execute if data storage vp_hunger:io {temp_prefix:"vp_hunger:seed_0/"} run \
data modify storage vp_hunger:io result set value [\
	[112.5d,132.0d,-123.5d],\
	[-14.5d,125.0d,-82.5d],\
	[113.5d,126.0d,45.5d],\
	[14.5d,125.0d,59.5d],\
	[-93.5d,137.0d,104.5d],\
	[-129.5d,133.0d,-46.5d],\
	[104.5d,126.0d,-63.5d],\
	[-18.5d,125.0d,-38.5d],\
	[102.5d,136.0d,114.5d],\
	[-20.5d,129.0d,76.5d],\
	[-123.5d,134.0d,72.5d],\
	[-95.5d,126.0d,-109.5d],\
	[-50.5d,135.0d,133.5d],\
	[-129.5d,132.0d,22.5d]\
]

# seed_1相对位置列表
execute if data storage vp_hunger:io {temp_prefix:"vp_hunger:seed_1/"} run \
data modify storage vp_hunger:io result set value [\
	[16.5d,148.0d,-36.5d],\
	[-32.5d,134.0d,-104.5d],\
	[-126.5d,129.0d,-110.5d],\
	[-132.5d,154.0d,-31.5d],\
	[-127.5d,156.0d,45.5d],\
	[-114.5d,157.0d,127.5d],\
	[22.5d,136.0d,131.5d],\
	[76.5d,118.0d,114.5d],\
	[129.5d,133.0d,54.5d],\
	[84.5d,133.0d,-16.5d]\
]

# seed_2相对位置列表
execute if data storage vp_hunger:io {temp_prefix:"vp_hunger:seed_2/"} run \
data modify storage vp_hunger:io result set value [\
	[-128.2d,130.0d,-73.7d],\
	[-42.2d,127.0d,-71.7d],\
	[19.8d,122.0d,9.3d],\
	[4.8d,138.0d,123.3d],\
	[110.8d,130.0d,106.3d],\
	[133.8d,132.0d,15.3d],\
	[88.8d,130.0d,-47.7d],\
	[33.8d,134.0d,-112.7d],\
	[-30.2d,63.0d,24.3d]\
]

# 获取基准位置
execute store result score temp_x int run data get storage vp_core:io field_center[0] 10
execute store result score temp_y int run data get storage vp_core:io field_center[1] 10
execute store result score temp_z int run data get storage vp_core:io field_center[2] 10

# 相对位置与基准位置相加
execute store result score loop int run data get storage vp_hunger:io result
execute if score loop int matches 1.. run function vp_hunger:shift_tp_points