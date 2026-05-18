#sky_war:resource_point/set
# sky_war:resource_point/_new调用

data modify entity @s data.resource_item set from storage sky_war:io input.resource_item
data modify entity @s data.resource_base set from storage sky_war:io input.resource_base
execute store result score @s resource_cd run data get storage sky_war:io input.resource_cd
execute store result score @s resource_timer run data get storage sky_war:io input.resource_timer
execute store result score @s max_count run data get storage sky_war:io input.max_count