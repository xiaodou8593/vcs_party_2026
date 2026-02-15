#vp_hunger:items/powder_rod/_proj
# 把数据模板投射到临时对象
# 输入数据模板storage vp_hunger:io input

data modify storage vp_hunger:io bobber_uuid set from storage vp_hunger:io input.bobber_uuid
execute store result score next_clock int run data get storage vp_hunger:io input.next_clock