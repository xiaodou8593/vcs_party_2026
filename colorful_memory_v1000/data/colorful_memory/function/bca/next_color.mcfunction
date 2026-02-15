scoreboard players add #reached_level CMgloCtir 1
scoreboard players set #timer CMgloCtir 80
execute unless data storage colorful_memory:main disappear_sequence[0] run return fail
data modify storage colorful_memory:main micro.block_name set from storage colorful_memory:main disappear_sequence[0]
data remove storage colorful_memory:main disappear_sequence[0]
function colorful_memory:bca/disappear_a_color with storage colorful_memory:main micro
execute unless data storage colorful_memory:main disappear_sequence[0] run return 1
data modify storage colorful_memory:main micro.block_name set from storage colorful_memory:main disappear_sequence[0]
function colorful_memory:bca/update_color_going_to_disappear with storage colorful_memory:main micro