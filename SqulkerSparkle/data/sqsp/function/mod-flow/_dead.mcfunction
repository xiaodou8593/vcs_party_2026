#function sqsp:fish/become
tag @s remove sqsp_player
gamemode spectator @s
attribute @s scale modifier remove sqsp-init
#
tag @s add temp
    execute as @e[tag=avatar] if score @s avatar_id = @p[tag=temp] uid run kill @s
tag @s remove temp