##
data modify storage _ output set value []
## 进行特征匹配
data modify storage _ ___ set value []
   # 若模式非负，则从左侧输入中提取特征物品 （目前捏起物品时为 1，其他为 0。即捏起物品时只从左侧提取特征。
   # ! 需要升级一波了... 检测是否存在组件变动，或仅组件变动。现在这样没法检测从什么收纳袋里捏起物品。
   data modify storage _ _ set value []
   $execute if score filter _ matches 0.. run data modify storage _ _ append from storage _ raw[0][$(attr)]
   $execute if score filter _ matches 0.. run data modify storage _ _ append from storage _ raw[0][{components:{"minecraft:bundle_contents":[$(attr)]}}]
      execute if data storage _ _[0] run data modify storage _ _[].left set value 1b
         data modify storage _ ___ append from storage _ _[]
   # 若模式非正，则从右侧提取物品
   data modify storage _ _ set value []
   $execute if score filter _ matches ..0 run data modify storage _ _ append from storage _ raw[1][$(attr)]
   $execute if score filter _ matches ..0 run data modify storage _ _ append from storage _ raw[1][{components:{"minecraft:bundle_contents":[$(attr)]}}]
      execute if data storage _ _[0] run data modify storage _ _[].right set value 1b
         data modify storage _ ___ append from storage _ _[]
                        #data modify storage _ monit set from storage _ ___
                        #data remove storage _ monit[].components
                        #execute store result score EleCount Monitor-Debug run data get storage _ ___
   ## 开始筛选
            #say filter
            #data modify storage _ monit set from storage _ ___
            #execute if score filter _ matches 0.. run say 0+
            #execute if score filter _ matches ..0 run say 0-
   data modify storage _ slot set from storage _ ___[0].Slot
      function _inv:trace/spec_filter0 with storage _