scoreboard players remove #i calc.dah 1
execute if score #i calc.dah matches 0.. positioned ~ ~1 ~ run return run function standd:game/plate/higher

data modify storage dah: pos set value {x:0.0d,y:0.0d,z:0.0d}
data modify storage dah: pos.x set from storage dah: location[2][0]
data modify storage dah: pos.y set from storage dah: location[2][1]
data modify storage dah: pos.z set from storage dah: location[2][2]
function standd:game/plate/__clone with storage dah: pos