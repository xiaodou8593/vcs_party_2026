
fill ~0.7 ~0.7 ~0.7 ~-0.7 ~-0.7 ~-0.7 air replace snow_block
setblock ~ ~ ~ snow_block keep
execute if block ~ ~ ~ snow_block run setblock ~ ~ ~ air destroy
kill