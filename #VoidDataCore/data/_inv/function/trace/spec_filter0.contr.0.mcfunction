## 比对 raw0
# 输入
data remove storage _ _
data remove storage _ item
    $data modify storage _ item set from storage _ raw[1][{Slot:$(slot)b,part:"$(part)"}]

#    tellraw @a ["\u00a7c[]",{"storage":"_","nbt":"___[0]"},"\n","\u00a7a[]",{"storage":"_","nbt":"item"}]
    # 比对
    data remove storage _ item.right
    data remove storage _ ___[0].left
    data modify storage _ _ set from storage _ item
    execute store result score _ _ run data modify storage _ _ set from storage _ ___[0] 
        # 
        data modify storage _ part set from storage _ ___[0].part
        execute if score _ _ matches 1.. run function _inv:trace/spec_filter0.true.0 with storage _