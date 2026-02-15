#standd:meta/gain_emerald
# standd:meta/rewarding调用

execute store result score inp int run random value 10..15
execute if entity @s[tag=d.artist.died] store result score inp int run random value 3..5
tellraw @s ["",{"text":"emerald: ","color":"dark_green","bold":true},{"text":"+","color":"gray"},{"score":{"name":"inp","objective":"int"},"color":"gray"}]
function vp_core:emerald/_add