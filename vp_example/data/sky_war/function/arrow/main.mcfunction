#sky_war:arrow/main
# sky_war:main调用

execute as @s[tag=!sw_inited] run function sky_war:arrow/init

execute as @s[tag=sw_arrow] run function sky_war:arrow/main_speed

execute if data entity @s {inGround:1b} run kill @s