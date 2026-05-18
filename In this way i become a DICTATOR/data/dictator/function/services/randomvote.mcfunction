tellraw @s {"text":"\u00a77\u00a7o由于你一直摆烂不进行\u00a7a投票\u00a7r/或\u00a7c弃票\u00a7r\u00a77\u00a7o，已自动帮你\u00a7a投票\u00a7r"}
clear @s carrot_on_a_stick[minecraft:custom_data={cardtype:8}]
clear @s carrot_on_a_stick[minecraft:custom_data={cardtype:9}]
tag @s add self
tag @r[tag=!self] add rndvote
tag @s remove self
scoreboard players add @a[tag=rndvote,limit=1] vote 1
#公告
tellraw @a [{"selector":"@s"},{"text": "向","color": "gold"},{"selector":"@a[tag=rndvote,limit=1]","color": "white"},{"text": "投了一票！","color": "gold"}]
tag @a[tag=rndvote,limit=1] remove rndvote
#时刻注意刷新票数
execute as @a run scoreboard players operation @s vote_display = @s vote
scoreboard players add @s punishment 1
execute if score @s punishment matches ..3 run tellraw @s [{"text": "\u00a77\u00a7o事不过三，这是第"},{"color": "red","score":{"name":"@s","objective":"punishment"}},{"text":"\u00a77\u00a7o次警告"}]