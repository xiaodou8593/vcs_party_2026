# 获取参数
function vdc:built_in/gnr/_get_selector
data modify storage _ import.args.host set from storage _ selector
#
tp 0-0-0-0-3 ~ ~ ~ ~ ~
    data modify storage _ import.args.Pos set from entity 0-0-0-0-3 Pos
    data modify storage _ import.args.Rotation set from entity 0-0-0-0-3 Rotation
tp 0-0-0-0-3 0.0 0.0 0.0
# 拼合参数
data modify storage _ args set from storage _ import.args
data modify storage _ args.pos_x set from storage _ import.args.Pos[0]
data modify storage _ args.pos_y set from storage _ import.args.Pos[1]
data modify storage _ args.pos_z set from storage _ import.args.Pos[2]
data modify storage _ args.rot_x set from storage _ import.args.Rotation[0]
data modify storage _ args.rot_y set from storage _ import.args.Rotation[1]
function _clo:order/args/as-pos-rotation.splice with storage _ args