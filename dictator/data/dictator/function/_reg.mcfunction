#dictator:_reg
# 注册dictator到vp_core

function dictator:_zero
# 设置模块基本信息
data modify storage vp_core:io game_namespace set value "dictator"
data modify storage vp_core:io game_prefix set value "dictator:"
data modify storage vp_core:io game_name set value {text:"于是我成为了独裁者",color:"aqua"}
data modify storage vp_core:io game_desc set value [\
	{text:"特殊规则的类狼人杀游戏",color:"gray"},\
]
data modify storage vp_core:io game_display set value {\
	item_icon:{id:"minecraft:carrot_on_a_stick",count:1b,components:{"minecraft:item_model":"dictator_display"}},\
	head_pic:{id:"minecraft:carrot_on_a_stick",count:1b,components:{"minecraft:item_model":"dictator_display"}},\
}
data modify storage vp_core:io version_range set value [0,10000]
data modify storage vp_core:io game_state set value "preparing"
data modify storage vp_core:io field_size set value 3
data modify storage vp_core:io field_height set value 5
data modify storage vp_core:io field_center set value [-8.0d,-63.0d,8.5d]
# 将模块基本信息导出为数据模板
function dictator:_model

# 将数据模板注入到vp_core
data modify storage vp_core:class list_games append from storage dictator:io result