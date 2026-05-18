# args(macro): rxr, ryr (range 半角度e3)
#   scb(count,_)
# 

$execute store result storage _ rx double 0.001 run random value -$(rxr)..$(rxr)
$execute store result storage _ ry double 0.001 run random value -$(ryr)..$(ryr)

function sqsp:projectile/p/splash_droplet with storage _

scoreboard players remove count _ 1
execute if score count _ matches 1.. run function sqsp:projectile/splash_droplet with storage _