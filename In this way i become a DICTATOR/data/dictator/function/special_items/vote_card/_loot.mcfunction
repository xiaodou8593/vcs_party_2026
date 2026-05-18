#dictator:special_items/vote_card/_loot
# 获得vote_card掉落物实例
# 输入执行位置
# 输出entity @e[tag=result,limit=1]

function dictator:special_items/vote_card/_gain
tag @e[tag=result] remove result
summon item ~ ~ ~ {Tags:["result"],Item:{id:"minecraft:carrot_on_a_stick",\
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
}}
data modify entity @e[tag=result,limit=1] Item set from storage dictator:io result