#dictator:special_items/vote_card/main
# vote_card主程序

execute if score @s votecard_carrots matches 1.. if data entity @s SelectedItem.components."minecraft:custom_data".item_instance{vote_card:true} run function dictator:special_items/vote_card/find_people_main
execute if score @s votecard_carrots matches 1.. if data entity @s equipment.offhand.components."minecraft:custom_data".item_instance{vote_card:true} run function dictator:special_items/vote_card/find_people_main

scoreboard players set @s votecard_carrots 0