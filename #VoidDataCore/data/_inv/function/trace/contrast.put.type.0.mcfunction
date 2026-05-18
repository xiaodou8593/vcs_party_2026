
            ## 行为类型判断
            execute store result score a _ run data get storage _ diff.cursor.from.count
            execute store result score b _ run data get storage _ diff.cursor.to.count
                execute store result storage _ diff.cursor.delta int 1 run scoreboard players operation b _ -= a _
                    #
                    execute unless data storage _ diff.cursor.to.id store result storage _ diff.cursor.action_code int -10 run return run data modify storage _ diff.cursor.action set value "remove"
                    execute unless data storage _ diff.cursor.from.id store result storage _ diff.cursor.action_code int 10 run return run data modify storage _ diff.cursor.action set value "move"
                    #
                    execute if score b _ matches 1.. store result storage _ diff.cursor.action_code int 1 run return run data modify storage _ diff.cursor.action set value "plus"
                    execute if score b _ matches ..-1 store result storage _ diff.cursor.action_code int -1 run return run data modify storage _ diff.cursor.action set value "minus"