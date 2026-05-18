# 删除当前表格，切换到上一个表格。
# 与 

## 处理数据
execute store result storage _ uid int 1 run scoreboard players get @s uid
function _inv:switch/x/del_this with storage _

## 加载
function _inv:load/all