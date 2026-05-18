#
execute unless data storage : sqsp.palette[0] run function sqsp:team/_set_palette
#
data modify storage _ min set value 0
execute store result storage _ max int 0.99999999 run data get storage : sqsp.palette
    execute store result storage _ index int 1 run function sqsp:p/macro_random with storage _
        function sqsp:team/p/draw.color with storage _
        function sqsp:team/p/draw.team with storage _
        