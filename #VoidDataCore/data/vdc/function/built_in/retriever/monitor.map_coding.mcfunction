##
$execute unless data storage vdc:sys retriever-map[{str:"$(selector)"}] run data modify storage vdc:sys retriever-map append value {str:$(selector)}
execute unless data storage vdc:sys retriever-map[{str:"$(selector)"}] run data modify storage vdc:sys retriever-map[-1].array set from entity @s UUID