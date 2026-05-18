#sqsp_vp:_reg
# 注册sqsp_vp到vp_core

function sqsp_vp:_zero
# 设置模块基本信息
data modify storage vp_core:io game_namespace set value "sqsp_vp"
data modify storage vp_core:io game_prefix set value "sqsp_vp:"
data modify storage vp_core:io game_name set value {text:"墨影烟花",color:"blue"}
data modify storage vp_core:io game_desc set value [\
	{text:"按S键+空格键可进行折跃",color:"gray"},\
	{text:"发射墨囊，涂鸦颜色",color:"gray"},\
	{text:"率先达到6000分的队伍获胜",color:"gray"}\
]
data modify storage vp_core:io game_display set value {\
	item_icon:{id:"minecraft:blue_glazed_terracotta",count:1b},\
	head_pic:{id:"minecraft:structure_void",count:1b,components:{"minecraft:item_model":""}},\
}
data modify storage vp_core:io version_range set value [0,10000]
data modify storage vp_core:io game_state set value "preparing"
data modify storage vp_core:io field_size set value 3
data modify storage vp_core:io field_height set value 2
data modify storage vp_core:io field_center set value [-1.5d,-7.0d,-1.0d]
# 将模块基本信息导出为数据模板
function sqsp_vp:_model

# 将数据模板注入到vp_core
data modify storage vp_core:class list_games append from storage sqsp_vp:io result