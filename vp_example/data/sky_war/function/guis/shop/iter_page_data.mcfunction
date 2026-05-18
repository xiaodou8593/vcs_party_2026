#sky_war:guis/shop/iter_page_data
# sky_war:guis/shop/main调用

execute store result score temp_type int run data get storage iframe:io player.page_data.type
execute if score temp_type int matches 0 run function sky_war:guis/shop/iter_0
execute if score temp_type int matches 1 run function sky_war:guis/shop/iter_1
execute if score temp_type int matches 2 run function sky_war:guis/shop/iter_2
execute if score temp_type int matches 3 run function sky_war:guis/shop/iter_3
execute if score temp_type int matches 4 run function sky_war:guis/shop/iter_4
function iframe:player_space/_store

scoreboard players set update_gui int 1