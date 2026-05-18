#sqsp_vp:gain_emerald
# sqsp_vp:rewarding调用

execute store result score inp int run random value 3..8
tellraw @s ["",{"text":"emerald: ","color":"dark_green","bold":true},{"text":"+","color":"gray"},{"score":{"name":"inp","objective":"int"},"color":"gray"}]
function vp_core:emerald/_add