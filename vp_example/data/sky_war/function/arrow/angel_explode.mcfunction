#sky_war:arrow/angel_explode
# sky_war:arrow/angel_rider调用

summon minecraft:firework_rocket ~ ~ ~ {Life:1,LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1b,components:{"minecraft:fireworks":{explosions:[{colors:[2147483647],shape:"large_ball"}]}}}}
execute at @s[scores={sw_team=0}] as @a[tag=vp_gamer,distance=..10,scores={sw_team=1}] run effect give @s minecraft:glowing 90 1 true
execute at @s[scores={sw_team=1}] as @a[tag=vp_gamer,distance=..10,scores={sw_team=0}] run effect give @s minecraft:glowing 90 1 true

execute at @s[scores={sw_team=0}] as @a[tag=vp_gamer,distance=..60,scores={sw_team=0}] run effect give @s minecraft:night_vision 40 1 true
execute at @s[scores={sw_team=1}] as @a[tag=vp_gamer,distance=..60,scores={sw_team=1}] run effect give @s minecraft:night_vision 40 1 true