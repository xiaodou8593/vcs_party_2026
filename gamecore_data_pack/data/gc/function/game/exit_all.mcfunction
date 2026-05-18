execute if score state gc matches 0.. run return run tellraw @a {text: "\u6e38\u620f\u65e0\u6cd5\u9000\u51fa\uff0c\u8bf7\u7b49\u5f85\u5bf9\u5c40\u7ed3\u675f\uff01", color: "red"}
data modify storage vp_core:io game_state set value "over"
tellraw @a {text: ""}
