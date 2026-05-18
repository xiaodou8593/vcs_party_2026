#sky_war:guis/shop/list_2
# sky_war:guis/shop/main调用

data modify storage iframe:io player.page_data.type set value 2
function sky_war:guis/shop/get_page_data
execute at @s run playsound minecraft:block.barrel.close player @s ~ ~ ~ 1.0 2.0
scoreboard players set update_gui int 1