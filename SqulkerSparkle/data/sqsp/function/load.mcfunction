scoreboard objectives add avatar_id dummy
scoreboard objectives add sqsp.move_cd dummy
scoreboard objectives add _ dummy
scoreboard objectives add uid dummy
scoreboard objectives add setting dummy
#scoreboard objectives add sqsp.stick_side dummy
scoreboard objectives add sqsp.data dummy

## 队伍
# white
# light_gray
# gray
# black
# brown
# red
# orange
# yellow
# lime
# green
# cyan
# light_blue
# blue
# purple
# magenta
# pink

team add sqsp.white {"translate":"sqsp.white",                                 fallback:"白色"}
team add sqsp.light_gray {"translate":"sqsp.light_gray",                       fallback:"淡灰"}
team add sqsp.gray {"translate":"sqsp.gray",                                   fallback:"灰色"}
team add sqsp.black {"translate":"sqsp.black",                                 fallback:"黑色"}
team add sqsp.brown {"translate":"sqsp.brown",                                 fallback:"棕色"}
team add sqsp.red {"translate":"sqsp.red",                                     fallback:"红色"}
team add sqsp.orange {"translate":"sqsp.orange",                               fallback:"橙色"}
team add sqsp.yellow {"translate":"sqsp.yellow",                               fallback:"黄色"}
team add sqsp.lime {"translate":"sqsp.lime",                                   fallback:"黄绿"}
team add sqsp.green {"translate":"sqsp.green",                                 fallback:"绿色"}
team add sqsp.cyan {"translate":"sqsp.cyan",                                   fallback:"青色"}
team add sqsp.light_blue {"translate":"sqsp.light_blue",                       fallback:"淡蓝"}
team add sqsp.blue {"translate":"sqsp.blue",                                   fallback:"蓝色"}
team add sqsp.purple {"translate":"sqsp.purple",                               fallback:"紫色"}
team add sqsp.magenta {"translate":"sqsp.magenta",                             fallback:"品红"}
team add sqsp.pink {"translate":"sqsp.pink",                                   fallback:"粉红"}
# white
# gray
# dark_gray
# black
# dark_red
# red
# gold
# yellow
# green
# dark_green
# dark_aqua
# aqua
# dark_blue
# blue
# dark_purple
# light_purple
team modify sqsp.white color white
team modify sqsp.light_gray color gray
team modify sqsp.gray color dark_gray
team modify sqsp.black color black
team modify sqsp.brown color dark_red
team modify sqsp.red color red
team modify sqsp.orange color gold
team modify sqsp.yellow color yellow
team modify sqsp.lime color green
team modify sqsp.green color dark_green
team modify sqsp.cyan color dark_aqua
team modify sqsp.light_blue color aqua
team modify sqsp.blue color dark_blue
team modify sqsp.purple color blue
team modify sqsp.magenta color dark_purple
team modify sqsp.pink color light_purple
team modify sqsp.white color reset
team modify sqsp.light_gray color reset
team modify sqsp.gray color reset
team modify sqsp.black color reset
team modify sqsp.brown color reset
team modify sqsp.red color reset
team modify sqsp.orange color reset
team modify sqsp.yellow color reset
team modify sqsp.lime color reset
team modify sqsp.green color reset
team modify sqsp.cyan color reset
team modify sqsp.light_blue color reset
team modify sqsp.blue color reset
team modify sqsp.purple color reset
team modify sqsp.magenta color reset
team modify sqsp.pink color reset

team modify sqsp.white prefix [     { color:white,        translate:"sqsp.white",         fallback:"[白色]"},{color:white,text:""}]
team modify sqsp.light_gray prefix [{ color:gray,         translate:"sqsp.light_gray",    fallback:"[淡灰]"},{color:white,text:""}]
team modify sqsp.gray prefix [      { color:dark_gray,    translate:"sqsp.gray",          fallback:"[灰色]"},{color:white,text:""}]
team modify sqsp.black prefix [     { color:black,        translate:"sqsp.black",         fallback:"[黑色]"},{color:white,text:""}]
team modify sqsp.brown prefix [     { color:dark_red,     translate:"sqsp.brown",         fallback:"[棕色]"},{color:white,text:""}]
team modify sqsp.red prefix [       { color:red,          translate:"sqsp.red",           fallback:"[红色]"},{color:white,text:""}]
team modify sqsp.orange prefix [    { color:gold,         translate:"sqsp.orange",        fallback:"[橙色]"},{color:white,text:""}]
team modify sqsp.yellow prefix [    { color:yellow,       translate:"sqsp.yellow",        fallback:"[黄色]"},{color:white,text:""}]
team modify sqsp.lime prefix [      { color:green,        translate:"sqsp.lime",          fallback:"[黄绿]"},{color:white,text:""}]
team modify sqsp.green prefix [     { color:dark_green,   translate:"sqsp.green",         fallback:"[绿色]"},{color:white,text:""}]
team modify sqsp.cyan prefix [      { color:dark_aqua,    translate:"sqsp.cyan",          fallback:"[青色]"},{color:white,text:""}]
team modify sqsp.light_blue prefix [{ color:aqua,         translate:"sqsp.light_blue",    fallback:"[淡蓝]"},{color:white,text:""}]
team modify sqsp.blue prefix [      { color:blue,         translate:"sqsp.blue",          fallback:"[蓝色]"},{color:white,text:""}]
team modify sqsp.purple prefix [    { color:dark_purple,  translate:"sqsp.purple",        fallback:"[紫色]"},{color:white,text:""}]
team modify sqsp.magenta prefix [   { color:light_purple, translate:"sqsp.magenta",       fallback:"[品红]"},{color:white,text:""}]
team modify sqsp.pink prefix [      { color:"#ec9999",    translate:"sqsp.pink",          fallback:"[粉红]"},{color:white,text:""}]


team modify sqsp.white seeFriendlyInvisibles false
team modify sqsp.light_gray seeFriendlyInvisibles false
team modify sqsp.gray seeFriendlyInvisibles false
team modify sqsp.black seeFriendlyInvisibles false
team modify sqsp.brown seeFriendlyInvisibles false
team modify sqsp.red seeFriendlyInvisibles false
team modify sqsp.orange seeFriendlyInvisibles false
team modify sqsp.yellow seeFriendlyInvisibles false
team modify sqsp.lime seeFriendlyInvisibles false
team modify sqsp.green seeFriendlyInvisibles false
team modify sqsp.cyan seeFriendlyInvisibles false
team modify sqsp.light_blue seeFriendlyInvisibles false
team modify sqsp.blue seeFriendlyInvisibles false
team modify sqsp.purple seeFriendlyInvisibles false
team modify sqsp.magenta seeFriendlyInvisibles false
team modify sqsp.pink seeFriendlyInvisibles false






#give @a ink_sac[use_cooldown={seconds:0.25},\
#                    consumable={animation:"toot_horn",consume_seconds:0.05,sound:"minecraft:item.ink_sac.use"},\
#                    custom_data={use:{cmd:"function sqsp:item/ink_sac/shoot"}}] 64
#
#give @a ink_sac[consumable={animation:"toot_horn",consume_seconds:0.05,sound:"minecraft:item.ink_sac.use"},custom_data={use:{cmd:"function sqsp:item/ink_sac/shoot"}}] 64
summon marker ~ ~ ~ {UUID:[I;1,0,0,1]}