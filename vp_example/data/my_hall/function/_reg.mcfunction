#my_hall:_reg
# 注册大厅，投射到临时对象

data modify storage my_hall:io input set value {}
data modify storage my_hall:io input.hall_center set value [200.0d,-60.0d,50.0d]
data modify storage my_hall:io input.hall_size set value 3
data modify storage my_hall:io input.hall_height set value 1
data modify storage my_hall:io input.hall_prefix set value "my_hall:"
data modify storage my_hall:io input.hall_spawn set value [-10.0d,16.0d,26.0d]
data modify storage my_hall:io input.hall_area_uuid set value ""

# 注册数据模板投射到临时对象
function my_hall:_proj