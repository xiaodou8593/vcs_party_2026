execute store result score #player_count gc if entity @a[tag=playing]
data modify entity @s text set value [{translate: "\u5df2\u51c6\u5907\u4eba\u6570: %s/2", with: [{score: {name: "#player_count", objective: "gc"}}]}, {text: "\n\n\u53ef\u5728\u4e66\u67b6\u5904\u9605\u8bfb\u6e38\u620f\u89c4\u5219", color: "gray"}]
