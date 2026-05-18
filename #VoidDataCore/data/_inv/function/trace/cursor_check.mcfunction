$data modify storage _ _ set from storage vdc:pllib 0[{uid:$(uid)}].buffer.Inv.Record[0].cursor
item replace entity 0-0-0-0-3 contents from entity @s player.cursor
    data modify storage _ cursor set value {}
    data modify storage _ cursor set from entity 0-0-0-0-3 item
        execute store result score _ _ run data modify storage _ _ set from storage _ cursor
        execute if score _ _ matches 1.. run function _inv:trace/--triggered
