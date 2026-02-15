#vp_hunger:_del_async_start
# 开始析构游戏实例

data modify storage vp_core:io game_state set value "clearing"

# 销毁event实例
function vp_hunger:event/_del

team remove vp_hunger_supply

# 调用析构主程序
schedule function vp_hunger:_del_async_main 1t replace