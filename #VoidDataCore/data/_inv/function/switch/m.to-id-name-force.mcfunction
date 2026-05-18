data modify storage _ inventory set value x
scoreboard players set return _ 0
$data modify storage _ inventory set from storage vdc:pllib 0[{uid:$(uid)}].Inv[{id:$(id)}]
execute if data storage _ {inventory:"x"} run scoreboard players set return _ 1
    # if
    execute if score return _ matches 1 run data modify storage _ inventory set from storage vdc:inv default[0]
    execute if score return _ matches 1 run data modify storage _ inventory.id set from storage _ id
    execute if score return _ matches 1 run data modify storage _ inventory.name set from storage _ name
$data remove storage vdc:pllib 0[{uid:$(uid)}].Inv[{id:$(id)}]
                #execute if data storage _ Cplx{id:0} store result storage _ Cplx.id int 1 run scoreboard players add @s inv.defcount 1
$data modify storage vdc:pllib 0[{uid:$(uid)}].Inv prepend from storage _ inventory
execute store result score @s inv.part.backpack run data get storage _ inventory.active_score.bp
execute store result score @s inv.part.hotbar run data get storage _ inventory.active_score.hb
execute store result score @s inv.part.equip run data get storage _ inventory.active_score.eq
execute store result score @s inv.part.ender run data get storage _ inventory.active_score.ed
execute store result score @s inv.part.root run data get storage _ inventory.id