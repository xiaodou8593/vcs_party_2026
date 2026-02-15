#vp_hunger:items/powder_rod/_reg_souvenir
# 注册纪念品

data remove storage vp_core:io list_souvenirs[{prefix:"vp_hunger:items/powder_rod/"}]
data modify storage vp_core:io list_souvenirs append value {\
	id:"minecraft:fishing_rod",\
	count:1b,\
	components:{\
		"minecraft:custom_name":{"text":"火药钓竿","color":"dark_red"}\
	},\
	prefix:"vp_hunger:items/powder_rod/",\
	namespace:"vp_hunger",\
	CD:600,\
	price:35\
}