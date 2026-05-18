#sky_war:items/sky_sword/_gain
# 获得sky_sword实例对象
# 输出storage sky_war:io result

# sel_func:手持执行, off_func:副手执行, inv_func:背包执行, head_func:头戴执行, chest_func:胸甲执行, legs_func:护腿执行, feet_func:脚部执行
data modify storage sky_war:io result set value {\
	id:"minecraft:golden_sword",\
	count:1b,\
	components:{\
		"minecraft:custom_name":{\
			"text":"天空之剑",\
			"color":"gold",\
			"bold":true\
		},\
		"minecraft:enchantments":{\
			"minecraft:sharpness":20\
		},\
		"minecraft:custom_data":{\
			item_instance:{\
				sel_func:"sky_war:items/sky_sword/main",\
				off_func:"sky_war:items/sky_sword/main",\
				data:{\
				}\
			},\
			sw_sys_item:1b\
		}\
	}\
}