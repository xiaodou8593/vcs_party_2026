#execute anchored eyes run function vdc:built_in/gnr/_me.noob_raycast.block {block:"",cmd:"",step:0.05,max:6}
$execute unless block ^ ^ ^ $(block) run return run $(cmd)
$execute if entity @s[distance=..$(max)] positioned ^ ^ ^$(step) run function vdc:built_in/gnr/_me.noob_raycast.block-unless {block:"$(block)",cmd:"$(cmd)",step:"$(step)",max:$(max)}