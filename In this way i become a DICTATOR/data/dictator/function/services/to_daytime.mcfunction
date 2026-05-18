execute if score $day int matches 1 as @a[team=ingame] run function dictator:special_items/card_firstdaytime
execute unless score $day int matches 1 as @a[team=ingame] run function dictator:special_items/card_daytime
scoreboard players set $gamepause boolean 0