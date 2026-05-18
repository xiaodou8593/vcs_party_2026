#sky_war:guis/shop/iter_0
# sky_war:guis/shop/iter_page_data调用

execute if score temp_n int matches 0 run \
	data modify storage iframe:io player.page_data.list append value {\
		id:"minecraft:dried_kelp",\
		count:1b,\
		components:{\
			"minecraft:lore":[\
				{"text":"1铁锭","italic":false,"color":"white"}\
			],\
			"minecraft:custom_data":{\
				iframe_ui:1b\
			}\
		},\
		price:[1,0,0]\
	}

execute if score temp_n int matches 1 run \
	data modify storage iframe:io player.page_data.list append value {\
		id:"minecraft:cooked_beef",\
		count:1b,\
		components:{\
			"minecraft:lore":[\
				{"text":"5铁锭","italic":false,"color":"white"}\
			],\
			"minecraft:custom_data":{\
				iframe_ui:1b\
			}\
		},\
		price:[5,0,0]\
	}

execute if score temp_n int matches 2 run \
	data modify storage iframe:io player.page_data.list append value {\
		id:"minecraft:chorus_fruit",\
		count:1b,\
		components:{\
			"minecraft:lore":[\
				{"text":"5铁锭","italic":false,"color":"white"}\
			],\
			"minecraft:custom_data":{\
				iframe_ui:1b\
			}\
		},\
		price:[5,0,0]\
	}

execute if score temp_n int matches 3 run \
	data modify storage iframe:io player.page_data.list append value {\
		id:"minecraft:golden_apple",\
		count:1b,\
		components:{\
			"minecraft:lore":[\
				{"text":"3金锭","italic":false,"color":"gold"}\
			],\
			"minecraft:custom_data":{\
				iframe_ui:1b\
			}\
		},\
		price:[0,3,0]\
	}

execute if score temp_n int matches 4 run \
	data modify storage iframe:io player.page_data.list append value {\
		id:"minecraft:enchanted_golden_apple",\
		count:1b,\
		components:{\
			"minecraft:lore":[\
				{"text":"1绿宝石","italic":false,"color":"dark_green"}\
			],\
			"minecraft:custom_data":{\
				iframe_ui:1b\
			}\
		},\
		price:[0,0,1]\
	}

execute if score temp_n int matches 5 run \
	data modify storage iframe:io player.page_data.list append value {\
		id:"minecraft:pufferfish",\
		count:1b,\
		components:{\
			"minecraft:lore":[\
				{"text":"10金锭","italic":false,"color":"gold"}\
			],\
			"minecraft:custom_data":{\
				iframe_ui:1b\
			}\
		},\
		price:[0,10,0]\
	}

execute if score temp_n int matches 6 run \
	data modify storage iframe:io player.page_data.list append value {\
		id:"minecraft:potion",\
		count:1b,\
		components:{\
			"minecraft:lore":[\
				{"text":"1金锭","italic":false,"color":"gold"}\
			],\
			"minecraft:custom_data":{\
				iframe_ui:1b\
			},\
			"minecraft:potion_contents": {\
				potion: "minecraft:strong_healing"\
			}\
		},\
		price:[0,1,0]\
	}

execute if score temp_n int matches 7 run \
	data modify storage iframe:io player.page_data.list append value {\
		id:"minecraft:splash_potion",\
		count:1b,\
		components:{\
			"minecraft:lore":[\
				{"text":"1金锭","italic":false,"color":"gold"}\
			],\
			"minecraft:custom_data":{\
				iframe_ui:1b\
			},\
			"minecraft:potion_contents": {\
				potion: "minecraft:strong_healing"\
			}\
		},\
		price:[0,1,0]\
	}

execute if score temp_n int matches 8 run \
	data modify storage iframe:io player.page_data.list append value {\
		id:"minecraft:potion",\
		count:1b,\
		components:{\
			"minecraft:lore":[\
				{"text":"1金锭","italic":false,"color":"gold"}\
			],\
			"minecraft:custom_data":{\
				iframe_ui:1b\
			},\
			"minecraft:potion_contents": {\
				potion: "minecraft:long_night_vision"\
			}\
		},\
		price:[0,1,0]\
	}

execute if score temp_n int matches 9 run \
	data modify storage iframe:io player.page_data.list append value {\
		id:"minecraft:potion",\
		count:1b,\
		components:{\
			"minecraft:lore":[\
				{"text":"1绿宝石","italic":false,"color":"dark_green"}\
			],\
			"minecraft:custom_data":{\
				iframe_ui:1b\
			},\
			"minecraft:potion_contents": {\
				potion: "minecraft:long_invisibility"\
			}\
		},\
		price:[0,0,1]\
	}

execute if score temp_n int matches 10 run \
	data modify storage iframe:io player.page_data.list append value {\
		id:"minecraft:milk_bucket",\
		count:1b,\
		components:{\
			"minecraft:lore":[\
				{"text":"10铁锭","italic":false,"color":"white"}\
			],\
			"minecraft:custom_data":{\
				iframe_ui:1b\
			}\
		},\
		price:[10,0,0]\
	}