#sky_war:guis/shop/enter

function iframe:player_space/_get
# 保存末影箱
execute unless data storage iframe:io player.cache_ender run function iframe:_save_ender
# 退出计时器
execute unless data storage iframe:io player.move_timer run data modify storage iframe:io player.move_timer set value 0
# 页面信息: cur是当前页, totoal是总页数, list是当前页物品（可异步加载）, len是当前页物品数量
execute unless data storage iframe:io player.page_data run data modify storage iframe:io player.page_data set value {cur:1,total:1,list:[],len:0,type:0}
function sky_war:guis/shop/get_page_data
function iframe:player_space/_store

function sky_war:guis/shop/items