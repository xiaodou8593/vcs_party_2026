#sky_war:guis/shop/iter_4
# sky_war:guis/shop/iter_page_data调用

execute if score temp_n int matches 0 run \
	data modify storage iframe:io player.page_data.list append value {\
		id:"minecraft:glass",\
		count:1b,\
		components:{\
			"minecraft:lore":[\
				{"text":"180铁锭","italic":false,"color":"white"}\
			],\
			"minecraft:custom_name":{\
				"text":"防空盖",\
				"bold":true,\
				"italic":false\
			},\
			"minecraft:custom_data":{\
				iframe_ui:1b\
			}\
		},\
		refresh_page:1b,\
		gain_func:"sky_war:map_sets/_build_cover",\
		price:[180,0,0]\
	}
execute if score temp_n int matches 0 if score @s sw_team matches 0 if data storage sky_war:io map_sets{red_cover:1b} run \
	function sky_war:guis/shop/buy_checked
execute if score temp_n int matches 0 if score @s sw_team matches 1 if data storage sky_war:io map_sets{blue_cover:1b} run \
	function sky_war:guis/shop/buy_checked

execute if score temp_n int matches 1 run \
	data modify storage iframe:io player.page_data.list append value {\
		id:"minecraft:beacon",\
		count:1b,\
		components:{\
			"minecraft:lore":[\
				{"text":"40金锭","italic":false,"color":"gold"}\
			],\
			"minecraft:custom_name":{\
				"text":"警报信标",\
				"bold":true,\
				"italic":false\
			},\
			"minecraft:custom_data":{\
				iframe_ui:1b\
			}\
		},\
		refresh_page:1b,\
		gain_func:"sky_war:map_sets/_build_beacon",\
		price:[0,40,0]\
	}
execute if score temp_n int matches 1 if score @s sw_team matches 0 if data storage sky_war:io map_sets{red_beacon:1b} run \
	function sky_war:guis/shop/buy_checked
execute if score temp_n int matches 1 if score @s sw_team matches 1 if data storage sky_war:io map_sets{blue_beacon:1b} run \
	function sky_war:guis/shop/buy_checked

execute if score temp_n int matches 2 run \
	data modify storage iframe:io player.page_data.list append value {\
		id:"minecraft:chest",\
		count:1b,\
		components:{\
			"minecraft:lore":[\
				{"text":"150铁锭","italic":false,"color":"white"}\
			],\
			"minecraft:custom_name":{\
				"text":"储物箱",\
				"bold":true,\
				"italic":false\
			},\
			"minecraft:custom_data":{\
				iframe_ui:1b\
			}\
		},\
		refresh_page:1b,\
		gain_func:"sky_war:map_sets/_build_chest",\
		price:[150,0,0]\
	}
execute if score temp_n int matches 2 if score @s sw_team matches 0 if data storage sky_war:io map_sets{red_chest:1b} run \
	function sky_war:guis/shop/buy_checked
execute if score temp_n int matches 2 if score @s sw_team matches 1 if data storage sky_war:io map_sets{blue_chest:1b} run \
	function sky_war:guis/shop/buy_checked

execute if score temp_n int matches 3 run \
	data modify storage iframe:io player.page_data.list append value {\
		id:"minecraft:dispenser",\
		count:1b,\
		components:{\
			"minecraft:lore":[\
				{"text":"3绿宝石","italic":false,"color":"dark_green"}\
			],\
			"minecraft:custom_name":{\
				"text":"导弹发射器",\
				"bold":true,\
				"italic":false,\
				"color":"yellow"\
			},\
			"minecraft:custom_data":{\
				iframe_ui:1b\
			}\
		},\
		refresh_page:1b,\
		gain_func:"sky_war:map_sets/_build_missile_shooter",\
		price:[0,0,3]\
	}
execute if score temp_n int matches 3 if score @s sw_team matches 0 if data storage sky_war:io map_sets{red_missile_shooter:1b} run \
	function sky_war:guis/shop/buy_checked
execute if score temp_n int matches 3 if score @s sw_team matches 1 if data storage sky_war:io map_sets{blue_missile_shooter:1b} run \
	function sky_war:guis/shop/buy_checked