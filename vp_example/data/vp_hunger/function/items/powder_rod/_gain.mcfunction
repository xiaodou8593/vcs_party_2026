#vp_hunger:items/powder_rod/_gain
# 获得火药钓竿实例对象
# 输出storage vp_hunger:io result

# sel_func:手持执行, off_func:副手执行, inv_func:背包执行, head_func:头戴执行, chest_func:胸甲执行, legs_func:护腿执行, feet_func:脚部执行
data modify storage vp_hunger:io result set value {\
	id:"minecraft:fishing_rod",\
	count:1b,\
	components:{\
		"minecraft:custom_name":{\
			text:"火药钓竿",\
			"color":"dark_red"\
		},\
		"minecraft:custom_data":{\
			item_instance:{\
				sel_func:"vp_hunger:items/powder_rod/main",\
				data:{\
				}\
			}\
		}\
	}\
}