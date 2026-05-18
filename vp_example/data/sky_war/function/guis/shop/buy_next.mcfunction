#sky_war:guis/shop/buy_next
# sky_war:guis/shop/buy_check调用

scoreboard players set update_gui int 1

$data modify storage iframe:io player.buy_select set from storage iframe:io player.page_data.list[$(temp_index)]

execute if data storage iframe:io player.buy_select.buy_check run return fail

# 获取当前货币数量
execute store result score temp_iron int run clear @s minecraft:iron_ingot 0
execute store result score temp_gold int run clear @s minecraft:gold_ingot 0
execute store result score temp_emer int run clear @s minecraft:emerald 0
execute store result score temp_price_0 int run data get storage iframe:io player.buy_select.price[0]
execute store result score temp_price_1 int run data get storage iframe:io player.buy_select.price[1]
execute store result score temp_price_2 int run data get storage iframe:io player.buy_select.price[2]
# 比较价格
scoreboard players set res int 1
execute if score temp_iron int < temp_price_0 int run scoreboard players set res int 0
execute if score temp_gold int < temp_price_1 int run scoreboard players set res int 0
execute if score temp_emer int < temp_price_2 int run scoreboard players set res int 0
execute if score res int matches 0 at @s run return run playsound minecraft:entity.villager.no player @s ~ ~ ~ 1.0 1.0

execute at @s run playsound minecraft:block.note_block.pling player @s ~ ~ ~ 1.0 1.5

# 扣除货币
execute store result storage iframe:io price_0 int 1 run scoreboard players get temp_price_0 int
execute store result storage iframe:io price_1 int 1 run scoreboard players get temp_price_1 int
execute store result storage iframe:io price_2 int 1 run scoreboard players get temp_price_2 int
function sky_war:guis/shop/buy_cost with storage iframe:io {}

# 刷新页面
execute if data storage iframe:io player.buy_select.refresh_page run data modify storage iframe:io player.page_data.list set value []
execute if data storage iframe:io player.buy_select.refresh_page run function iframe:player_space/_store

# 获取商品
execute if data storage iframe:io player.buy_select.gain_func run \
	return run function sky_war:guis/shop/call_gain_func with storage iframe:io player.buy_select

data remove storage iframe:io player.buy_select.components."minecraft:custom_data".iframe_ui
data remove storage iframe:io player.buy_select.components."minecraft:lore"[-1]
tag @e[tag=result] remove result
execute at @s run summon item ~ ~ ~ {Tags:["result"],Item:{id:"minecraft:glass",count:1b}}
data modify entity @e[tag=result,limit=1] Item set from storage iframe:io player.buy_select