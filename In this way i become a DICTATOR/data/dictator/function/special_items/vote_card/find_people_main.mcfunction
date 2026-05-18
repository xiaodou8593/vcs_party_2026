clear @s carrot_on_a_stick[custom_data~{item_instance:{vote_card:true}}]
scoreboard players enable @s tp_trigger
tellraw @s {"text":"已使用，接下来点击下列名字即可把对应玩家传送至你身前",extra:[{text:"\n注意，你只有一次机会！",color:"red"}]}
tag @s add finded

data modify storage dictator:io macro_args set value {}

function dictator:special_items/vote_card/find_people_loop