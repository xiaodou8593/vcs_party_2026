scoreboard players set end_gain gc -1
execute as @a[tag=playing, scores={gc.sit=1}] run function gc:game/reward_right/nested_execute_0
execute as @a[tag=playing, scores={gc.sit=0}] run function gc:game/reward_right/nested_execute_1
tellraw @a {translate: "%s\u7834\u4ea7\uff0c%s\u83b7\u80dc\uff01\n\u80dc\u8005\u83b7\u5f97%s\u4e2a\u7eff\u5b9d\u77f3\uff01", with: [{selector: "@a[tag=playing,scores={gc.sit=0},limit=1]"}, {selector: "@a[tag=playing,scores={gc.sit=1},limit=1]"}, {score: {name: "end_gain", objective: "gc"}}], color: "green"}
