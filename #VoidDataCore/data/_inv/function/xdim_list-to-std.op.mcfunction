#从 sto(_,inv>XDL) 中提取数据转为标准存储格式

data remove storage vdc:inv 1
data modify storage vdc:inv 1.Ender set from storage _ inv>XDL
data modify storage vdc:inv 1.Unsorted.Inv set from storage _ inv>XDL
data modify storage vdc:inv 1.Unsorted.Equip set from storage _ inv>XDL