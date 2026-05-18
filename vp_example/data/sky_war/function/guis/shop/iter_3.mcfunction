#sky_war:guis/shop/iter_3
# sky_war:guis/shop/iter_page_data调用

execute if score temp_n int matches 0 run \
	data modify storage iframe:io player.page_data.list append value {\
		id:"minecraft:arrow",\
		count:64b,\
		components:{\
			"minecraft:lore":[\
				{"text":"2金锭","italic":false,"color":"gold"}\
			],\
			"minecraft:custom_data":{\
				iframe_ui:1b\
			}\
		},\
		price:[0,2,0]\
	}

execute if score temp_n int matches 1 run \
	data modify storage iframe:io player.page_data.list append value {\
		id:"minecraft:tipped_arrow",\
		count:16b,\
		components:{\
			"minecraft:lore":[\
				{"text":"2金锭","italic":false,"color":"gold"}\
			],\
			"minecraft:potion_contents":{\
				potion: "minecraft:strong_harming"\
			},\
			"minecraft:custom_data":{\
				iframe_ui:1b\
			}\
		},\
		price:[0,2,0]\
	}

execute if score temp_n int matches 2 run \
	data modify storage iframe:io player.page_data.list append value {\
		id:"minecraft:spectral_arrow",\
		count:32b,\
		components:{\
			"minecraft:lore":[\
				{"text":"2金锭","italic":false,"color":"gold"}\
			],\
			"minecraft:custom_data":{\
				iframe_ui:1b\
			}\
		},\
		price:[0,2,0]\
	}