#vp_jsfs:gain_emerald
# vp_jsfs:rewarding调用

scoreboard players operation inp int = @s gc.money
tellraw @a ["",{"text":"emerald: ","color":"dark_green","bold":true},{"text":"+","color":"gray"},{"score":{"name":"inp","objective":"int"},"color":"gray"}]
function vp_core:emerald/_add