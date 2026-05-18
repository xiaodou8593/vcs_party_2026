particle cloud ~ ~0.75 ~ 0 0 0 0.05 5 force @a[distance=1..]

execute store result score count _ if items entity @s container.* *[custom_data~{id:"sqsp:ink_sac"}]
execute unless score count _ matches 3.. run give @s ink_sac[use_cooldown={seconds:0.25},\
                    consumable={animation:"toot_horn",consume_seconds:0.05,sound:"minecraft:item.ink_sac.use"},\
                    custom_data={id:"sqsp:ink_sac",use:{cmd:"function sqsp:item/ink_sac/shoot"}}] 3
