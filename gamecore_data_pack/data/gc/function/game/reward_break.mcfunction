scoreboard players set end_gain gc -1
execute as @a[tag=playing] run function gc:game/reward_break/nested_execute_0
execute if score end_gain gc matches -1 run return run tellraw @a {text: "\u672a\u6210\u529f\u7ed9\u4e88\u7eff\u5b9d\u77f3\uff0c\u8bf7\u68c0\u67e5\u6e38\u620f\u72b6\u6001\uff01", color: "red"}
tellraw @a {translate: "\u53cc\u53cc\u7834\u4ea7\uff0c\u5e73\u5c40\uff01\u83b7\u5f97%s\u4e2a\u7eff\u5b9d\u77f3\uff01", with: [{score: {name: "end_gain", objective: "gc"}}], color: "yellow"}
