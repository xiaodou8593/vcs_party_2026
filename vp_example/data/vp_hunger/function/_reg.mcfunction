#vp_hunger:_reg
# 注册vp_hunger到vp_core

function vp_hunger:_zero
# 设置模块基本信息
data modify storage vp_core:io game_namespace set value "vp_hunger"
data modify storage vp_core:io game_prefix set value "vp_hunger:"
data modify storage vp_core:io game_name set value {text:"vp_hunger",color:"dark_green","bold":true}
data modify storage vp_core:io game_desc set value [\
	{text:"物资匮乏，生物不会正常生成！",color:"gray"},\
	{text:"每间隔一段时间会发生集体食人时间！",color:"gray"},\
	{text:"活到最后就是胜利！",color:"gray"}\
]
data modify storage vp_core:io game_display set value {\
	item_icon:{id:"minecraft:grass_block",count:1b},\
	head_pic:{id:"minecraft:structure_void",count:1b,components:{"minecraft:item_model":""}},\
}
data modify storage vp_core:io version_range set value [0,10000]
data modify storage vp_core:io game_state set value "preparing"
data modify storage vp_core:io field_size set value 6
data modify storage vp_core:io field_height set value 4
data modify storage vp_core:io field_center set value [1000.0d,-60.0d,200.0d]
# 将模块基本信息导出为数据模板
function vp_hunger:_model

# 将数据模板注入到vp_core
data modify storage vp_core:class list_games append from storage vp_hunger:io result