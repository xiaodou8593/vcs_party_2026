#vp_jsfs:_reg
# 注册vp_jsfs到vp_core

function vp_jsfs:_zero
# 设置模块基本信息
data modify storage vp_core:io game_namespace set value "vp_jsfs"
data modify storage vp_core:io game_prefix set value "vp_jsfs:"
data modify storage vp_core:io game_name set value {text:"财富即正义",color:"aqua"}
data modify storage vp_core:io game_desc set value [\
	{text:"用钱贿赂法官，赢者通吃，败者破产！",color:"gray"},\
]
data modify storage vp_core:io game_display set value {\
	item_icon:{id:"minecraft:gold_ingot",count:1b},\
	head_pic:{id:"minecraft:gold_ingot",count:1b},\
}
data modify storage vp_core:io version_range set value [0,10000]
data modify storage vp_core:io game_state set value "preparing"
data modify storage vp_core:io field_size set value 3
data modify storage vp_core:io field_height set value 2
data modify storage vp_core:io field_center set value [24.5d,-57d,25d]
# 将模块基本信息导出为数据模板
function vp_jsfs:_model

# 将数据模板注入到vp_core
data modify storage vp_core:class list_games append from storage vp_jsfs:io result