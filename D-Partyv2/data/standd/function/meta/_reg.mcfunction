#standd:meta/_reg
# 注册meta到vp_core

function standd:meta/_zero
# 设置模块基本信息
data modify storage vp_core:io game_namespace set value "standd"
data modify storage vp_core:io game_prefix set value "standd:meta/"
data modify storage vp_core:io game_name set value {text:"艺术家",color:"aqua"}
data modify storage vp_core:io game_desc set value [\
	{text:"快速站到地板上的特定颜色上，",color:"gray",italic:false},\
	{text:"避免掉入虚空！",color:"gray",italic:false},\
]
data modify storage vp_core:io game_display set value {\
	item_icon:{id:"yellow_terracotta",count:1},\
	head_pic:{id:"minecraft:structure_void",count:1,components:{"minecraft:item_model":"yellow_terracotta"}},\
}
data modify storage vp_core:io version_range set value [0,10000]
data modify storage vp_core:io game_state set value "preparing"
data modify storage vp_core:io field_size set value 1
data modify storage vp_core:io field_height set value 1
data modify storage vp_core:io field_center set value [-6530d,0.0d,3200d]
# 将模块基本信息导出为数据模板
function standd:meta/_model

# 将数据模板注入到vp_core
data modify storage vp_core:class list_games append from storage standd:io result