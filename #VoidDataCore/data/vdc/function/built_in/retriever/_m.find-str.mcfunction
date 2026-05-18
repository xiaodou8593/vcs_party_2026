# 确定实体未加载后再使用该函数，不然可能会导致强加载区块被卸载等问题。
# execute unless entity ... run function vdc:built_in/retriever/_find with storage _ import
# 参数 sto(_,import){ s:target/*UUID*/ , i:mode(0: 仅寻找 | 1*: 寻找后执行命令 | 2*: 执行命令且不卸载)  *s:cmd}
#
## 检测实体是否存在
$execute unless score $(target) vdc.rtvr.pos.x matches -2147483648..2147483647 run return run function vdc:built_in/retriever/monitor.map_waste_clearing {uuidstr:"$(target)"}

## 启动加载程序
scoreboard players set retriever.loading _ 1

## 转为十六进制格式
### 查找对应区块
#$scoreboard players operation chunk#x _ = $(target) vdc.rtvr.pos.x
#$scoreboard players operation chunk#z _ = $(target) vdc.rtvr.pos.z
#scoreboard players operation chunk#x _ /= 16 num
#scoreboard players operation chunk#z _ /= 16 num

## 数据转写
data modify storage vdc:sys retriever-loads append from storage _ import
$execute store result storage _ x int 1 run scoreboard players get $(target) vdc.rtvr.pos.x
$execute store result storage _ z int 1 run scoreboard players get $(target) vdc.rtvr.pos.z
data modify storage vdc:sys retriever-loads[-1].x set from storage _ x
data modify storage vdc:sys retriever-loads[-1].z set from storage _ z

## 加载区块
execute store result storage vdc:sys retriever-loads[-1].x int 1 run function vdc:built_in/retriever/find.chunkload with storage _