execute if score round gc matches 1..8 run return run function gc:__tick__/state_1/modify_money/nested_return_0
execute if score round gc matches 9.. run return run function gc:__tick__/state_1/modify_money/nested_return_1
execute if score round gc matches ..0 run return run tellraw @a {translate: "\u5728\u5224\u5b9a\u9636\u6bb5\u65f6\uff0c\u6e38\u620f\u8f6e\u6b21\u6570\u975e\u6cd5\uff1a%s\uff0c\u9884\u671f\u5e94\u5f53\u5927\u4e8e\u7b49\u4e8e1", with: [{score: {name: "round", objective: "gc"}}], color: "red"}
tellraw @a {text: "\u5728\u5224\u5b9a\u9636\u6bb5\u65f6\uff0c\u6e38\u620f\u8f6e\u6b21\u6570\u6ca1\u6709\u503c\uff0c\u9884\u671f\u5e94\u5f53\u5927\u4e8e\u7b49\u4e8e1", color: "red"}
