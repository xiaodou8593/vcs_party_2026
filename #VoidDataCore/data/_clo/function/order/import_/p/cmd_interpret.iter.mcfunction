# 
$data modify storage _ order>cmd_format>op append from storage _ order>cmd_format>sheet.args.$(iter)
$data modify storage _ order>interpret>var set from storage _ order>cmd_format>sheet.iters[{name:"$(iter)"}]

execute store result score value _ run data get storage _ order>cmd_format>op[-1]
execute store result score step _ run data get storage _ order>interpret>var.step
execute store result score max _ run data get storage _ order>interpret>var.max
    scoreboard players operation value _ += step _
    execute if score value _ > max _ store result score value _ run data get storage _ order>interpret>var.init
        $execute store result storage _ order>interpret>op.args.$(iter) int 1 run scoreboard players get value _