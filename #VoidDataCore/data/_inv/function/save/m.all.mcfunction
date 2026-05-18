# {bp:"backpack", hb:"hotbar", eq:"equip", ed:"ender"}

##
    #
    function _inv:sort
    $data modify storage vdc:pllib 0[{uid:$(uid)}].Inv[0].$(bp) set from storage vdc:inv 1.Backpack
    $data modify storage vdc:pllib 0[{uid:$(uid)}].Inv[0].$(hb) set from storage vdc:inv 1.Hotbar
    $data modify storage vdc:pllib 0[{uid:$(uid)}].Inv[0].$(eq) set from storage vdc:inv 1.Equip
    $data modify storage vdc:pllib 0[{uid:$(uid)}].Inv[0].$(hb) set from storage vdc:inv 1.Hotbar