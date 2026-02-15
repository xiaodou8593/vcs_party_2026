data remove storage vp_core:class list_games[]
function standd:meta/_init
function standd:meta/_reg
data modify storage vp_core:io control_plate set from storage vp_core:class list_games[0]
execute as @a run function vp_core:player_types/joiner/_be
function vp_core:utils/game_control/_enter_game