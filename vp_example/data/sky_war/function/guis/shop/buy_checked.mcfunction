#sky_war:guis/shop/buy_checked
# sky_war:guis/shop/iter_$(i)调用

data modify storage iframe:io player.page_data.list[-1].components."minecraft:lore"[-1] set value {"text":"已购买","color":"gold","italic":false}
data modify storage iframe:io player.page_data.list[-1].buy_check set value 1b