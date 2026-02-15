#spleef.dah:_reg
# 注册spleef.dah到vp_core

function spleef.dah:_zero
# 设置模块基本信息
data modify storage vp_core:io game_namespace set value "spleef.dah"
data modify storage vp_core:io game_prefix set value "spleef.dah:"
data modify storage vp_core:io game_name set value {text:"掘一死战",color:"aqua"}
data modify storage vp_core:io game_desc set value [\
	{text:"挖掉敌人脚下的方块，让他们掉下去！",color:"gray",italic:false},\
	{text:"扔雪球也可以砸碎方块！",color:"gray",italic:false},\
]
data modify storage vp_core:io game_display set value {\
	item_icon:{id:"snow_block",count:1},\
	head_pic:{id:"minecraft:structure_void",count:1,components:{"minecraft:item_model":"snow_block"}},\
}
data modify storage vp_core:io version_range set value [0,10000]
data modify storage vp_core:io game_state set value "preparing"
data modify storage vp_core:io field_size set value 2
data modify storage vp_core:io field_height set value 1
data modify storage vp_core:io field_center set value [5900.0d,0.0d,100.0d]
# 将模块基本信息导出为数据模板
function spleef.dah:_model

# 将数据模板注入到vp_core
data modify storage vp_core:class list_games append from storage spleef.dah:io result