#sky_war:arrow/laser_rider
# sky_war:arrow/init_speed调用

tag @s add laser

scoreboard players set res int 0
execute on origin run scoreboard players operation res int = @s sw_team
scoreboard players operation @s sw_team = res int

scoreboard players set @s killtime 25

data modify storage vp_core:io input set value {del_func:"sky_war:arrow/laser_explode"}
function vp_core:utils/arrow_rider/_new
scoreboard players operation @e[tag=result,limit=1] sw_team = @s sw_team