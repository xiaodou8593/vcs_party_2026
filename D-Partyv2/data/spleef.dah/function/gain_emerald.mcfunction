#spleef.dah:gain_emerald
# spleef.dah:rewarding调用

execute store result score inp int run random value 10..15
tellraw @s ["",{"text":"emerald: ","color":"dark_green","bold":true},{"text":"+","color":"gray"},{"score":{"name":"inp","objective":"int"},"color":"gray"}]
function vp_core:emerald/_add