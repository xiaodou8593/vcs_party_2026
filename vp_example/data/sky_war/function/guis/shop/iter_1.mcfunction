#sky_war:guis/shop/iter_1
# sky_war:guis/shop/iter_page_data调用

execute if score temp_n int matches 0 run \
	data modify storage iframe:io player.page_data.list append value {\
		id:"minecraft:ender_pearl",\
		count:1b,\
		components:{\
			"minecraft:lore":[\
				{"text":"6金锭","italic":false,"color":"gold"}\
			],\
			"minecraft:custom_data":{\
				iframe_ui:1b\
			}\
		},\
		price:[0,6,0]\
	}

execute if score temp_n int matches 1 run \
	data modify storage iframe:io player.page_data.list append value {\
		id:"minecraft:totem_of_undying",\
		count:1b,\
		components:{\
			"minecraft:lore":[\
				{"text":"2绿宝石","italic":false,"color":"dark_green"}\
			],\
			"minecraft:custom_data":{\
				iframe_ui:1b\
			}\
		},\
		price:[0,0,2]\
	}

execute if score temp_n int matches 2 run \
	data modify storage iframe:io player.page_data.list append value {\
		id:"minecraft:snowball",\
		count:16b,\
		components:{\
			"minecraft:lore":[\
				{"text":"5金锭","italic":false,"color":"gold"}\
			],\
			"minecraft:custom_data":{\
				iframe_ui:1b\
			}\
		},\
		price:[0,5,0]\
	}

execute if score temp_n int matches 3 run \
	data modify storage iframe:io player.page_data.list append value {\
		id:"minecraft:end_crystal",\
		count:1b,\
		components:{\
			"minecraft:lore":[\
				{"text":"按Q回城","italic":false,"color":"gray"},\
				{"text":"6金锭","italic":false,"color":"gold"}\
			],\
			"minecraft:custom_data":{\
				iframe_ui:1b\
			}\
		},\
		price:[0,6,0]\
	}

return fail

execute if score temp_n int matches 5 run \
	data modify storage iframe:io player.page_data.list append value {\
		id:"minecraft:firework_rocket",\
		count:16b,\
		components:{\
			"minecraft:lore":[\
				{"text":"10金锭","italic":false,"color":"gold"}\
			],\
			"minecraft:fireworks":{\
				flight_duration:3\
			},\
			"minecraft:custom_data":{\
				iframe_ui:1b\
			}\
		},\
		price:[0,10,0]\
	}