#sky_war:shift_tp_points
# sky_war:_get_tp_points调用

execute store result score temp_dx int run data get storage sky_war:io result[0][0] 10
execute store result score temp_dy int run data get storage sky_war:io result[0][1] 10
execute store result score temp_dz int run data get storage sky_war:io result[0][2] 10
execute store result storage sky_war:io result[0][0] double 0.1 run scoreboard players operation temp_dx int += temp_x int
execute store result storage sky_war:io result[0][1] double 0.1 run scoreboard players operation temp_dy int += temp_y int
execute store result storage sky_war:io result[0][2] double 0.1 run scoreboard players operation temp_dz int += temp_z int

data modify storage sky_war:io result append from storage sky_war:io result[0]
data remove storage sky_war:io result[0]
scoreboard players remove loop int 1
execute if score loop int matches 1.. run function sky_war:shift_tp_points