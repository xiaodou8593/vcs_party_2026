#sky_war:read_player
# 完善玩家模型
# 标签#vp_core:read_player

scoreboard players operation vp_use_sb int = @s vp_use_sb
scoreboard players set @s vp_use_sb 0

scoreboard players operation vp_drop_item int = @s vp_drop_item
scoreboard players set @s vp_drop_item 0