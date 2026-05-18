#sky_war:_reg
# 注册sky_war到vp_core

function sky_war:_zero
# 设置模块基本信息
data modify storage vp_core:io game_namespace set value "sky_war"
data modify storage vp_core:io game_prefix set value "sky_war:"
data modify storage vp_core:io game_name set value {text:"sky_war",color:"dark_purple","bold":true}
data modify storage vp_core:io game_desc set value [\
	{text:"使用鞘翅在天空飞行",color:"gray"},\
	{text:"规定时间内击杀尽可能多的敌人！",color:"gray"},\
]
data modify storage vp_core:io game_display set value {\
	item_icon:{id:"minecraft:tinted_glass",count:1b},\
	head_pic:{id:"minecraft:structure_void",count:1b,components:{"minecraft:item_model":""}},\
}
data modify storage vp_core:io version_range set value [0,10000]
data modify storage vp_core:io game_state set value "preparing"
data modify storage vp_core:io field_size set value 8
data modify storage vp_core:io field_height set value 8
data modify storage vp_core:io field_center set value [8593.0d,-64.0d,-3528.0d]
# 将模块基本信息导出为数据模板
function sky_war:_model

# 将数据模板注入到vp_core
data modify storage vp_core:class list_games append from storage sky_war:io result