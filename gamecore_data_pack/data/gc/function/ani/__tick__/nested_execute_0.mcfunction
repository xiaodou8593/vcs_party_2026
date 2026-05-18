scoreboard players operation #time gc = countdown gc
execute store result score #decimal_time gc run scoreboard players operation #time gc /= #2 gc
scoreboard players operation #time gc /= #10 gc
scoreboard players operation #decimal_time gc %= #10 gc
title @a actionbar {translate: "\u8ddd\u79bb\u672c\u8f6e\u7ed3\u675f\u8fd8\u5269 %s.%s \u79d2", with: [{score: {name: "#time", objective: "gc"}}, {score: {name: "#decimal_time", objective: "gc"}}], color: "gray"}
