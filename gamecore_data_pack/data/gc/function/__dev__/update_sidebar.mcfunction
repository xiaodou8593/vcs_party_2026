scoreboard objectives remove gc.sidebar
scoreboard objectives add gc.sidebar dummy
scoreboard objectives setdisplay sidebar gc.sidebar
scoreboard players operation scale_left gc.sidebar = scale_left gc
scoreboard players operation scale_right gc.sidebar = scale_right gc
scoreboard players operation judge_patience gc.sidebar = judge_patience gc
scoreboard players operation loser gc.sidebar = loser gc
scoreboard players operation countdown gc.sidebar = countdown gc
scoreboard players operation round gc.sidebar = round gc
scoreboard players operation state gc.sidebar = state gc
scoreboard players operation left_money gc.sidebar = @a[tag=playing, scores={gc.sit=0}, limit=1] gc.money
scoreboard players operation right_money gc.sidebar = @a[tag=playing, scores={gc.sit=1}, limit=1] gc.money
