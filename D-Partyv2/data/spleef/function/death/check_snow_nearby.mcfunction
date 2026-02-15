execute on vehicle run return fail
execute if score #time calc.dah matches 600.. run return run function spleef:death/check_snow_nearby_fast
execute positioned ~ ~-0.7 ~ if block ~ ~ ~ snow_block run return run function spleef:death/clean_block
execute positioned ~ ~0.7 ~ if block ~ ~ ~ snow_block run return run function spleef:death/clean_block
execute positioned ~0.7 ~ ~ if block ~ ~ ~ snow_block run return run function spleef:death/clean_block
execute positioned ~-0.7 ~ ~ if block ~ ~ ~ snow_block run return run function spleef:death/clean_block
execute positioned ~ ~ ~0.7 if block ~ ~ ~ snow_block run return run function spleef:death/clean_block
execute positioned ~ ~ ~-0.7 if block ~ ~ ~ snow_block run return run function spleef:death/clean_block
kill