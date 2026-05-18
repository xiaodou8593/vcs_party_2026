# @s at @s
## 潜行阻断
#execute if predicate \
    {condition:"entity_properties",entity:"this",predicate:{type_specific:{type:"player",input:{sneak:true}}}} \
        run function sqsp:act/shift
execute unless function sqsp:p/dismount.c run function sqsp:act/shift
## S - 同步移动位置
execute if predicate \
    {condition:"entity_properties",entity:"this",predicate:{type_specific:{type:"player",input:{backward:true}}}} \
        run function sqsp:act/targeting
## Space - 移动
execute if predicate \
    {condition:"entity_properties",entity:"this",predicate:{type_specific:{type:"player",input:{jump:true}}}} \
        unless score @s sqsp.move_cd matches 1.. \
        run function sqsp:act/move
## 右键 - 发射（可以使用物品来实现