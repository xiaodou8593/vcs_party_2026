execute as @a[tag=sqsp_player] at @s run function sqsp:act/_input
execute as @a[tag=sqsp_player] at @s run function sqsp:to_main.pl
execute as @a[tag=sqsp_player] at @s on vehicle rotated as @s on passengers if entity @s[type=player] anchored eyes run particle crit ^ ^ ^2 0.0 0.0 0.0 0 1 force

scoreboard players remove @a[scores={sqsp.move_cd=1..}] sqsp.move_cd 1

scoreboard players add @a sqsp.move_cd 0
title @a[scores={sqsp.move_cd=..0}] actionbar '\u00a7e按 \u00a7f空格键 \u00a7e折跃'
title @a[scores={sqsp.move_cd=1..}] times 0 2 0
title @a[scores={sqsp.move_cd=1..}] actionbar '\u00a7c折跃冷却中'
title @a[scores={sqsp.move_cd=1..}] subtitle '\u00a7c折跃冷却中'
title @a[scores={sqsp.move_cd=1..}] title ''


advancement revoke @a from sqsp:reset_on_tickfunc