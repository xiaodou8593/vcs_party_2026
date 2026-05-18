#sky_war:resource_point/add_cnt
# sky_war:resource_point/summon_item调用

execute store result score temp_cnt int run data get entity @s Item.count
scoreboard players operation res int += temp_cnt int