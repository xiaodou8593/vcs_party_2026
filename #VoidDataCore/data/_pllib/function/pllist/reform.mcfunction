#
data modify storage : pllist append value {}
data modify storage : pllist[-1].name set from storage _ pllist[0].hover_event.name
data modify storage : pllist[-1].uuid set from storage _ pllist[0].hover_event.uuid
    #
    data remove storage _ pllist[0]
    execute if data storage _ pllist[0] run function _pllib:pllist/reform