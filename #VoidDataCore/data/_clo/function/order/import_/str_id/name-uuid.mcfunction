
    execute unless data storage _ import.name run data modify storage _ import-id-tmp.name set value "Nameless Mission"
    data modify storage _ import-id-tmp.uuid set from entity @s UUID
    #data modify storage _ import-id-tmp.uuid0 set from entity @s UUID[0]
    #data modify storage _ import-id-tmp.uuid1 set from entity @s UUID[1]
    #data modify storage _ import-id-tmp.uuid2 set from entity @s UUID[2]
    #data modify storage _ import-id-tmp.uuid3 set from entity @s UUID[3]
        #
        function _clo:order/import_/str_id/name-uuid._ with storage _ import-id-tmp