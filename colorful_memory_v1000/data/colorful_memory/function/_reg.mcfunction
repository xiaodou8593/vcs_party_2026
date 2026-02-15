#colorful_memory:_reg
# 注册colorful_memory到vp_core

function colorful_memory:_zero
# 设置模块基本信息
data modify storage vp_core:io game_namespace set value "colorful_memory"
data modify storage vp_core:io game_prefix set value "colorful_memory:"
data modify storage vp_core:io game_name set value {text:"有色记忆",color:"aqua"}
data modify storage vp_core:io game_desc set value [\
	{text:"考验记忆力的生存游戏",color:"gray"},\
]
data modify storage vp_core:io game_display set value {\
	item_icon:{id:"minecraft:white_glazed_terracotta",count:1b},\
	head_pic:{id:"minecraft:structure_void",count:1b,components:{"minecraft:item_model":""}},\
}
data modify storage vp_core:io version_range set value [0,10000]
data modify storage vp_core:io game_state set value "preparing"
data modify storage vp_core:io field_size set value 1
data modify storage vp_core:io field_height set value 1
data modify storage vp_core:io field_center set value [114.0d,0.0d,514.0d]
# 将模块基本信息导出为数据模板
function colorful_memory:_model

# 将数据模板注入到vp_core
data modify storage vp_core:class list_games append from storage colorful_memory:io result