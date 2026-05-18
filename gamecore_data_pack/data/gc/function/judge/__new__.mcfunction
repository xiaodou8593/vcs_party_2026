scoreboard players operation judge_patience gc = initial_judge_patience gc
function animated_java:judge/remove/all
execute positioned -12.3 -52.1 1.5 rotated 270 0 run function animated_java:judge/summon {args: {}}
execute as @e[type=item_display, tag=aj.judge.root] run function animated_java:judge/animations/idle/play
