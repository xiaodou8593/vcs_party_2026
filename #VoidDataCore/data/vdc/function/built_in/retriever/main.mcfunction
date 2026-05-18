##
    execute as @e[tag=vdc.monit] run function vdc:built_in/retriever/tracing
    execute as @e[tag=vdc.monit] run function vdc:built_in/retriever/main.en
execute as @e[tag=vdc.watcher] run function vdc:built_in/retriever/watching
execute if score retirever.dirty setting matches 1.. run function vdc:built_in/retriever/watching.dirty