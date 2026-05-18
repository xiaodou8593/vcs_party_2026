##初始化
execute unless score inv VMR matches -2147483648..2147483647 run function _inv:ctrl/init
##往没有Inv的空间里面注册Inv
    #玩家空间注册
#    data modify storage _ _ set value {0:{},1:[]}
#        data modify storage _ _.0 set from storage vdc:pllib 0
#        data modify storage _ _.1 append from storage _ _.0[{Inv:[]}]
#        data remove storage _ _.0[{Inv:[]}]
#        data modify storage _ _.0[].Inv set from storage vdc:inv default
#            data modify storage _ _.1 append from storage _ _.0[]
#                data modify storage vdc:pllib 0 set from storage _ _.1

## 格式注册
# 格式:> map{0:{ backpack:backpack .. }}
execute unless data storage vdc:inv map.0 run data modify storage vdc:inv map.0 set value {backpack:"Backpack",hotbar:"Hotbar",ender:"Ender",equip:"Equip"}
execute unless data storage vdc:inv combinations.0 run data modify storage vdc:inv combinations.0 set value {bp:"Backpack",hb:"Hotbar",ed:"Ender",eq:"Equip"}
data modify storage vdc:inv default set value [{name:"default",id:0,active_combo:{bp:"Backpack",hb:"Hotbar",ed:"Ender",eq:"Equip"},active_score:{bp:0,hb:0,ed:0,eq:0},Equip:[{},{},{},{},{}],Backpack:[],Hotbar:[],Ender:[]}]
##启动循环
schedule function _inv:tick 1t