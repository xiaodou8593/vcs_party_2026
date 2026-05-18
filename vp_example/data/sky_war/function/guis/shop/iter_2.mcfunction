#sky_war:guis/shop/iter_2
# sky_war:guis/shop/iter_page_data调用

execute if score temp_n int matches 0 run \
	data modify storage iframe:io player.page_data.list append value {\
		id:"minecraft:iron_sword",\
		count:1b,\
		components:{\
			"minecraft:lore":[\
				{"text":"50铁锭","italic":false,"color":"white"}\
			],\
			"minecraft:custom_name":{\
				"text":"正面钢刀",\
				"bold":true\
			},\
			"minecraft:enchantments":{\
				"minecraft:sharpness":50\
			},\
			"minecraft:custom_data":{\
				iframe_ui:1b\
			},\
			"minecraft:damage":256\
		},\
		price:[50,0,0]\
	}

execute if score temp_n int matches 1 run \
	data modify storage iframe:io player.page_data.list append value {\
		id:"minecraft:bow",\
		count:1b,\
		components:{\
			"minecraft:lore":[\
				{"text":"8金锭","italic":false,"color":"gold"}\
			],\
			"minecraft:custom_data":{\
				iframe_ui:1b\
			}\
		},\
		price:[0,8,0]\
	}

execute if score temp_n int matches 2 run \
	data modify storage iframe:io player.page_data.list append value {\
		id:"minecraft:crossbow",\
		count:1b,\
		components:{\
			"minecraft:lore":[\
				{"text":"8金锭","italic":false,"color":"gold"}\
			],\
			"minecraft:custom_data":{\
				iframe_ui:1b\
			}\
		},\
		price:[0,8,0]\
	}

execute if score temp_n int matches 3 run \
	data modify storage iframe:io player.page_data.list append value {\
		id:"minecraft:iron_sword",\
		count:1b,\
		components:{\
			"minecraft:lore":[\
				{"text":"1绿宝石","italic":false,"color":"dark_green"}\
			],\
			"minecraft:custom_name":{\
				"text":"转职: 正面钢刀",\
				"bold":true,\
				"italic":false\
			},\
			"minecraft:enchantments":{\
				"minecraft:sharpness":50\
			},\
			"minecraft:custom_data":{\
				iframe_ui:1b\
			}\
		},\
		refresh_page:1b,\
		gain_func:"sky_war:pro_sys/steel_sword/_be",\
		price:[0,0,1]\
	}
execute if score temp_n int matches 3 if score @s sw_pro matches 0 run \
	data modify storage iframe:io player.page_data.list[-1].components."minecraft:lore"[-1] set value {"text":"已购买","color":"gold","italic":false}
execute if score temp_n int matches 3 if score @s sw_pro matches 0 run \
	data modify storage iframe:io player.page_data.list[-1].buy_check set value 1b

execute if score temp_n int matches 4 run \
	data modify storage iframe:io player.page_data.list append value {\
		id:"minecraft:bow",\
		count:1b,\
		components:{\
			"minecraft:lore":[\
				{"text":"1绿宝石","italic":false,"color":"dark_green"}\
			],\
			"minecraft:custom_name":{\
				"text":"转职: 火焰弓",\
				"bold":true,\
				"italic":false,\
				"color":"dark_red"\
			},\
			"minecraft:enchantments":{\
				"minecraft:power":3,\
				"minecraft:flame":1\
			},\
			"minecraft:custom_data":{\
				iframe_ui:1b\
			}\
		},\
		refresh_page:1b,\
		gain_func:"sky_war:pro_sys/flame_bow/_be",\
		price:[0,0,1]\
	}
execute if score temp_n int matches 4 if score @s sw_pro matches 1 run \
	data modify storage iframe:io player.page_data.list[-1].components."minecraft:lore"[-1] set value {"text":"已购买","color":"gold","italic":false}
execute if score temp_n int matches 4 if score @s sw_pro matches 1 run \
	data modify storage iframe:io player.page_data.list[-1].buy_check set value 1b

execute if score temp_n int matches 5 run \
	data modify storage iframe:io player.page_data.list append value {\
		id:"minecraft:bow",\
		count:1b,\
		components:{\
			"minecraft:lore":[\
				{"text":"1绿宝石","italic":false,"color":"dark_green"}\
			],\
			"minecraft:custom_name":{\
				"text":"转职: 镭射弓",\
				"bold":true,\
				"italic":false\
			},\
			"minecraft:enchantments":{\
				"minecraft:power":1\
			},\
			"minecraft:custom_data":{\
				iframe_ui:1b\
			}\
		},\
		refresh_page:1b,\
		gain_func:"sky_war:pro_sys/laser_bow/_be",\
		price:[0,0,1]\
	}
execute if score temp_n int matches 5 if score @s sw_pro matches 2 run \
	data modify storage iframe:io player.page_data.list[-1].components."minecraft:lore"[-1] set value {"text":"已购买","color":"gold","italic":false}
execute if score temp_n int matches 5 if score @s sw_pro matches 2 run \
	data modify storage iframe:io player.page_data.list[-1].buy_check set value 1b

execute if score temp_n int matches 6 run \
	data modify storage iframe:io player.page_data.list append value {\
		id:"minecraft:bow",\
		count:1b,\
		components:{\
			"minecraft:lore":[\
				{"text":"1绿宝石","italic":false,"color":"dark_green"}\
			],\
			"minecraft:custom_name":{\
				"text":"转职: 天使弓",\
				"bold":true,\
				"italic":false,\
				"color":"yellow"\
			},\
			"minecraft:enchantments":{\
				"minecraft:power":1\
			},\
			"minecraft:custom_data":{\
				iframe_ui:1b\
			}\
		},\
		refresh_page:1b,\
		gain_func:"sky_war:pro_sys/angel_bow/_be",\
		price:[0,0,1]\
	}
execute if score temp_n int matches 6 if score @s sw_pro matches 3 run \
	data modify storage iframe:io player.page_data.list[-1].components."minecraft:lore"[-1] set value {"text":"已购买","color":"gold","italic":false}
execute if score temp_n int matches 6 if score @s sw_pro matches 3 run \
	data modify storage iframe:io player.page_data.list[-1].buy_check set value 1b

execute if score temp_n int matches 7 run \
	data modify storage iframe:io player.page_data.list append value {\
		id:"minecraft:golden_sword",\
		count:1b,\
		components:{\
			"minecraft:lore":[\
				{"text":"主手或副手持有，飞行中撞击敌人","italic":false,"color":"gray"},\
				{"text":"1绿宝石","italic":false,"color":"dark_green"}\
			],\
			"minecraft:custom_name":{\
				"text":"转职: 天空之剑",\
				"bold":true,\
				"italic":false,\
				"color":"gold"\
			},\
			"minecraft:enchantments":{\
				"minecraft:sharpness":20\
			},\
			"minecraft:custom_data":{\
				iframe_ui:1b\
			}\
		},\
		refresh_page:1b,\
		gain_func:"sky_war:pro_sys/sky_sword/_be",\
		price:[0,0,1]\
	}
execute if score temp_n int matches 7 if score @s sw_pro matches 4 run \
	data modify storage iframe:io player.page_data.list[-1].components."minecraft:lore"[-1] set value {"text":"已购买","color":"gold","italic":false}
execute if score temp_n int matches 7 if score @s sw_pro matches 4 run \
	data modify storage iframe:io player.page_data.list[-1].buy_check set value 1b