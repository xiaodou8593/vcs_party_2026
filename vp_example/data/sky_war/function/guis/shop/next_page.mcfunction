#sky_war:guis/shop/next_page
# sky_war:guis/shop/main调用

# 翻页信息
execute store result score temp_cur int run data get storage iframe:io player.page_data.cur
execute store result score temp_total int run data get storage iframe:io player.page_data.total

execute if score temp_cur int >= temp_total int at @s run playsound minecraft:block.note_block.bass player @a ~ ~ ~ 1.0 1.0
execute if score temp_cur int >= temp_total int run return run scoreboard players set update_gui int 1

execute at @s run playsound minecraft:block.lever.click player @s ~ ~ ~ 1.0 2.0
function sky_war:guis/shop/get_page_data
function iframe:player_space/_store

scoreboard players set update_gui int 1