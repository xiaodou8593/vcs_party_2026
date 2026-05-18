
execute positioned 0.5 0 0.5 run function sqsp:_stage_obj.summon

scoreboard objectives setdisplay sidebar sqsp.data
scoreboard players reset * sqsp.data
#
function sqsp:team/_set_palette

execute unless score sqsp.regen_on_graffiti setting matches -1 run schedule function sqsp:act/regen_on_graffiti/sch.main 3s

