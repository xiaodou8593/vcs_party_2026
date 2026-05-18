#vp_hunger:_init
# 初始化vp_hunger模块

data modify storage vp_hunger:io rec set value []

scoreboard players set 20 int 20
scoreboard players set 35 int 35
scoreboard players set 80 int 80

# 注册物品补给列表
function vp_hunger:init_supplies

# 设置结构池
data modify storage vp_hunger:io list_prefixs set value [\
	"vp_hunger:seed_0/",\
	"vp_hunger:seed_1/",\
	"vp_hunger:seed_2/"\
]

# 调用物品初始化
function vp_hunger:items/powder_rod/init