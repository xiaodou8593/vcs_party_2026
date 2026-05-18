#sky_war:items/flame_bow/_gain
# 获得flame_bow实例对象
# 输出storage sky_war:io result

# sel_func:手持执行, off_func:副手执行, inv_func:背包执行, head_func:头戴执行, chest_func:胸甲执行, legs_func:护腿执行, feet_func:脚部执行
data modify storage sky_war:io result set value {\
	id:"minecraft:bow",\
	count:1b,\
	components:{\
		"minecraft:custom_name":{\
			text:"火焰弓",\
			"color":"dark_red",\
			"bold":true,\
			"italic":false\
		},\
		"minecraft:enchantments":{\
			"minecraft:power":3,\
			"minecraft:flame":1\
		},\
		"minecraft:unbreakable":{},\
		"minecraft:custom_data":{\
			sw_sys_item:1b\
		}\
	}\
}