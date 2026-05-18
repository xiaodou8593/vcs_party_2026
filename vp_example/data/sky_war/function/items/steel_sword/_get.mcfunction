#sky_war:items/steel_sword/_get
# 获取实例对象到临时对象
# 输入物品实例对象storage vp_core:io this_item

data modify storage sky_war:io input set from storage vp_core:io this_item.components."minecraft:custom_data".item_instance.data
function sky_war:items/steel_sword/_proj