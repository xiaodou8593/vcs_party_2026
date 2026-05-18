execute if score @a[tag=playing, limit=1, scores={gc.sit=0}] gc.money < @a[tag=playing, limit=1, scores={gc.sit=1}] gc.money run return run function gc:game/reward_right
execute if score @a[tag=playing, limit=1, scores={gc.sit=0}] gc.money > @a[tag=playing, limit=1, scores={gc.sit=1}] gc.money run return run function gc:game/reward_left
function gc:game/reward_break
