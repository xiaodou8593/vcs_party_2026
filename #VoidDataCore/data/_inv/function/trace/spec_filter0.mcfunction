#> _inv:trace/spec_filter0
## 跳过重复项
$execute if data storage _ output[{slot:$(slot),part:"$(part)"}] run data remove storage _ ___[0]
data modify storage _ slot set from storage _ ___[0].Slot
data modify storage _ part set from storage _ ___[0].part
$execute if data storage _ output[{slot:$(slot),part:"$(part)"}] if data storage _ ___[0] run return run function _inv:trace/spec_filter0 with storage _
## 比对
# 
   execute if data storage _ ___[0].left run function _inv:trace/spec_filter0.contr.0 with storage _
    execute if data storage _ ___[0].right run function _inv:trace/spec_filter0.contr.1 with storage _
# 
data remove storage _ ___[0]
data modify storage _ slot set from storage _ ___[0].Slot
execute if data storage _ ___[0] run function _inv:trace/spec_filter0 with storage _
scoreboard players add run_times Monitor-Debug 1