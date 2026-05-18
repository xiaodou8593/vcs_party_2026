#sky_war:guis/shop/get_page_data
# sky_war:guis/shop/enter调用
# sky_war:guis/shop/last_page调用
# sky_war:guis/shop/next_page调用
# sky_war:guis/shop/list_0调用
# sky_war:guis/shop/list_1调用
# sky_war:guis/shop/list_2调用
# sky_war:guis/shop/list_3调用
# sky_war:guis/shop/list_4调用

data modify storage iframe:io player.page_data.total set value 1
data modify storage iframe:io player.page_data.list set value []
execute store result score temp_type int run data get storage iframe:io player.page_data.type
data modify storage iframe:io player.page_data.len set value 0
execute if score temp_type int matches 0 run data modify storage iframe:io player.page_data.len set value 11
execute if score temp_type int matches 1 run data modify storage iframe:io player.page_data.len set value 5
execute if score temp_type int matches 2 run data modify storage iframe:io player.page_data.len set value 8
execute if score temp_type int matches 3 run data modify storage iframe:io player.page_data.len set value 3
execute if score temp_type int matches 4 run data modify storage iframe:io player.page_data.len set value 4