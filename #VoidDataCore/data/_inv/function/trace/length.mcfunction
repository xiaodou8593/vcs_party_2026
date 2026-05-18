# 长度检测
    # 物品栏
    data modify storage _ raw set from storage _ __[1].Inv
        function vdc:built_in/nbtool/_stringize
        execute store result score a _ run data get storage _ output
    data modify storage _ raw set from storage _ __[0].Inv
        function vdc:built_in/nbtool/_stringize
        execute store result score aa _ run data get storage _ output
            #
            execute unless score a _ = aa _ run tag @s add _inv.trace.diff
            execute unless score a _ = aa _ run tag @s add _inv.trace.diff.inv
    # 末影箱
    data modify storage _ raw set from storage _ __[1].Ender
        function vdc:built_in/nbtool/_stringize
        execute store result score b _ run data get storage _ output
    data modify storage _ raw set from storage _ __[0].Ender
        function vdc:built_in/nbtool/_stringize
        execute store result score bb _ run data get storage _ output
            #
            execute unless score b _ = bb _ run tag @s add _inv.trace.diff
            execute unless score b _ = bb _ run tag @s add _inv.trace.diff.ender
    # 合成栏 | 
    #execute store result score c _ run data get storage _ __.0].Craft
    #data modify storage _ raw set from storage _ __.1].Craft
    #    function vdc:built_in/nbtool/_stringize
    #    execute store result score cc _ run data get storage _ __.1].Craft
    #        #
    #        execute unless score c _ = cc _ run tag @s add _inv.trace.diff
    #        execute unless score c _ = cc _ run tag @s add _inv.trace.diff.craft