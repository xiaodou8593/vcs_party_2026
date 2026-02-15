#vp_hunger:items/powder_rod/_gain_souvenir
# 获取纪念品套件
# 传入玩家为执行者

# 获取钓竿
execute at @s run function vp_hunger:items/powder_rod/_loot
give @s minecraft:gunpowder[minecraft:custom_data={powder_rod_set:1b}] 16