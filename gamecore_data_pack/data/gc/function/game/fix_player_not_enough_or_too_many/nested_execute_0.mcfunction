tellraw @a {text: "\u5c40\u5185\u73a9\u5bb6\u8fc7\u591a\uff0c\u6b63\u5728\u81ea\u52a8\u4fee\u590d...", color: "yellow"}
scoreboard players operation #to_remove gc = player_count gc
scoreboard players remove #to_remove gc 2
execute as @a[tag=playing] run function gc:game/fix_player_not_enough_or_too_many/remove_extra_players
tellraw @a {text: "\u4fee\u590d\u5b8c\u6210\uff01", color: "green"}
