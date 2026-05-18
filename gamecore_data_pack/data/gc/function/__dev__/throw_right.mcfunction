execute store success score #cleared_money gc run clear @s gold_ingot 1
execute if score #cleared_money gc matches 0 run return 0
scoreboard players operation judge_patience gc += judge_patience_addition gc
scoreboard players add scale_right gc 1
