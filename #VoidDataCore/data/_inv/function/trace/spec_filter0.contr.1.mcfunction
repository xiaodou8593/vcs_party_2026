## 比对 raw0
# 输入
data remove storage _ item
    $data modify storage _ item set from storage _ raw[0][{Slot:$(slot)b,part:"$(part)"}]
    #tellraw @a ["\u00a7c[]",{"storage":"_","nbt":"___[]"},"\n","\u00a7a[]",{"storage":"_","nbt":"___[]"}]
    # 比对
    data remove storage _ item.left
    data remove storage _ ___[0].right
    data modify storage _ _ set from storage _ item
    execute store result score _ _ run data modify storage _ _ set from storage _ ___[0] 
        #
        execute if score _ _ matches 1.. run function _inv:trace/spec_filter0.true.1 with storage _