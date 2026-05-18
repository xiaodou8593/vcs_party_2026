execute if score @s throwcard matches 1.. run item replace block 0 -64 0 container.0 with barrier
execute if score @s throwcard matches 1.. at @s run data modify block 0 -64 0 Items[0] set from entity @e[type=item,distance=..2,sort=nearest,limit=1] Item
execute if score @s throwcard matches 1.. run loot give @s mine 0 -64 0 barrier[custom_data={drop_contents:true}]
execute if score @s throwcard matches 1.. at @s run kill @e[type=item,distance=..2,sort=nearest,limit=1]
execute if score @s throwcard matches 1.. if score @s punishment matches ..3 run tellraw @s "\u00a77\u00a7o怎么，难道你想偷偷销毁你的卡耍赖皮？"
execute if score @s throwcard matches 1.. if score @s punishment matches ..3 run tellraw @s [{"text": "\u00a77\u00a7o事不过三，这是第"},{"color": "red","score":{"name":"@s","objective":"punishment"}},{"text":"\u00a77\u00a7o次警告"}]
execute if score @s punishment matches 4.. at @s run function dictator:services/punish
scoreboard players set @s throwcard 0