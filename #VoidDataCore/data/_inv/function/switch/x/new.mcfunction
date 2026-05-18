$data modify storage _ inventory.name set value "Inventory-$(id)"
$data modify storage vdc:pllib 0[{uid:$(uid)}].Inv prepend from storage _ inventory