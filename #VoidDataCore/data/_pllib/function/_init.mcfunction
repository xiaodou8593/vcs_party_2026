# 由于是极低频率的操作，所以直接用 with entity 了。需要 UUID 参数。
# function _pllib:_init with entity @s
## 
$data modify storage vdc:pllib 0[{uuid:{array:$(UUID)}}] set value {}
function _pllib:pl_init