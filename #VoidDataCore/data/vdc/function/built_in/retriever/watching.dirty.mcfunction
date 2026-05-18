        execute as @e[tag=vdc.watcher] on origin run tag @s add vdc.watched
        execute if entity @e[tag=vdc.monit,tag=!vdc.watched] as @e[type=item,tag=!vdc.watcher] run function vdc:built_in/retriever/_watcher.creating
            execute if entity @e[tag=vdc.monit,tag=!vdc.watched] run function vdc:built_in/retriever/_watcher.creating
        tag @a remove vdc.watched