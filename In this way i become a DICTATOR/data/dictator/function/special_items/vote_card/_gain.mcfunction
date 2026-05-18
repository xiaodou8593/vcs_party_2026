#dictator:special_items/vote_card/_gain
# 获得vote_card实例对象
# 输出storage dictator:io result

# sel_func:手持执行, off_func:副手执行, inv_func:背包执行, head_func:头戴执行, chest_func:胸甲执行, legs_func:护腿执行, feet_func:脚部执行
data modify storage dictator:io result set value {\
	id:"minecraft:carrot_on_a_stick",\
	count:1b,\
	components:{\
		"minecraft:item_name":{\
			text:"【投票】§r（右键使用）",\
			"color":"green"\
		},\
		"minecraft:lore":[{\
			text:"右键使用，将你想见到的人立即传送到你身边来",\
			"color":"red"\
		}],\
		"minecraft:custom_data":{\
			item_instance:{\
				sel_func:"dictator:special_items/vote_card/main",\
				off_func:"dictator:special_items/vote_card/main",\
				vote_card:true,\
				data:{\
				}\
			}\
		},\
		"minecraft:item_model":"vote"\
	}\
}