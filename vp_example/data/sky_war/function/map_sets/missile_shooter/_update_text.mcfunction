#sky_war:map_sets/missile_shooter/_update_text
# 更新文本
# 输出烟花数量<res,int>
# 传入实例为执行者

scoreboard players operation temp_cnt int = @s cnt
execute at @s store result score res int if items block ~ ~-0.65 ~ container.* minecraft:firework_rocket
data modify entity @s text set value [{"text":"已填充烟花:","color":"white"}, {"score":{"name":"temp_cnt","objective":"int"},"color":"aqua"},{"text":"/剩余:","color":"white"}, {"score":{"name":"res","objective":"int"},"color":"aqua"}]