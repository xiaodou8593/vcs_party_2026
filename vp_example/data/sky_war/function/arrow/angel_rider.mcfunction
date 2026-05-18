#sky_war:arrow/angel_rider
# sky_war:arrow/init_speed调用

scoreboard players set res int 0
execute on origin run scoreboard players operation res int = @s sw_team
scoreboard players operation @s sw_team = res int

scoreboard players set @s killtime 20

data modify storage vp_core:io input set value {del_func:"sky_war:arrow/angel_explode"}
function vp_core:utils/arrow_rider/_new
scoreboard players operation @e[tag=result,limit=1] sw_team = @s sw_team