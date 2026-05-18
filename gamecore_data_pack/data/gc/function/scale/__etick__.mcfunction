scoreboard players operation #torque gc = scale_left gc
scoreboard players operation #torque gc -= scale_right gc
scoreboard players operation #torque gc *= #1000 gc
scoreboard players set #target gc 0
scoreboard players operation #abs_torque gc = #torque gc
execute if score #abs_torque gc matches ..-1 run scoreboard players operation #abs_torque gc *= #-1 gc
execute if score #abs_torque gc > DEAD_ZONE gc run function gc:scale/__etick__/nested_execute_0
scoreboard players operation #diff gc = #target gc
scoreboard players operation #diff gc -= angle gc
scoreboard players operation #accel gc = #diff gc
scoreboard players operation #accel gc *= STIFF gc
scoreboard players operation #temp gc = vel gc
scoreboard players operation #temp gc *= DAMP gc
scoreboard players operation #accel gc -= #temp gc
scoreboard players operation #accel gc /= #1000 gc
scoreboard players operation vel gc += #accel gc
scoreboard players operation #impact gc = IMPACT gc
execute store result score #temp gc run random value 0..2147483647
scoreboard players operation #temp gc %= IMPACT_RANDOM_FLOATING_RANGE gc
scoreboard players operation #temp gc += IMPACT_RANDOM_FLOATING_MIN gc
scoreboard players operation #impact gc *= #temp gc
scoreboard players operation #impact gc /= #1000 gc
scoreboard players operation #temp gc = scale.impact gc
scoreboard players operation #temp gc *= #impact gc
scoreboard players operation vel gc += #temp gc
scoreboard players set scale.impact gc 0
scoreboard players operation angle gc += vel gc
execute if score angle gc > MAX_ANGLE gc run function gc:scale/__etick__/nested_execute_1
execute if score angle gc < MAX_ANGLE_NEG gc run function gc:scale/__etick__/nested_execute_2
data modify storage gc:io temp set value {left_rotation: {axis: [1, 0, 0]}}
execute store result storage gc:io temp.left_rotation.angle float 0.000017453292519943296 run scoreboard players get angle gc
data modify entity @s transformation.left_rotation set from storage gc:io temp.left_rotation
rotate 00000000-0000-0000-0000-000000000000 0 0
execute store result entity 00000000-0000-0000-0000-000000000000 Rotation[1] float 0.001 run scoreboard players get angle gc
execute at 00000000-0000-0000-0000-00000000000a rotated as 00000000-0000-0000-0000-000000000000 run function gc:scale/__etick__/nested_execute_3
execute if score 20time gc matches 5 run function gc:scale/update_left_golds
execute if score 20time gc matches 15 run function gc:scale/update_right_golds
execute if score 20time gc matches 0 run data modify entity 00000000-0000-0000-0001-000000000000 text set value {storage: "gc:data", nbt: "text.scale_left", interpret: true}
execute if score 20time gc matches 10 run data modify entity 00000000-0000-0000-0001-000000000001 text set value {storage: "gc:data", nbt: "text.scale_right", interpret: true}
