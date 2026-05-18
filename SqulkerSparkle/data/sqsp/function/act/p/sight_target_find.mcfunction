#execute if function sqsp:act/p/move.cond run summon armor_stand
execute if function sqsp:act/p/move.cond run return run summon marker ^ ^ ^1 {UUID:[I;-1,0,0,1]}
execute positioned ^ ^ ^0.5 run function sqsp:act/p/sight_target_find