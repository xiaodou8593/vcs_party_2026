scoreboard players operation judge_progress_last_tick gc = judge_progress gc
scoreboard players operation judge_progress gc = judge_patience gc
scoreboard players operation judge_progress gc *= #1000 gc
scoreboard players operation judge_progress gc /= max_judge_patience gc
execute if score judge_progress_last_tick gc matches ..333 if score judge_progress gc matches 333.. run function animated_java:judge/animations/angryeye2/play
execute if score judge_progress_last_tick gc matches 333.. if score judge_progress gc matches ..333 run function animated_java:judge/animations/angryeye/play
execute if score judge_progress_last_tick gc matches ..667 if score judge_progress gc matches 667.. run function animated_java:judge/animations/wideneye/play
execute if score judge_progress_last_tick gc matches 667.. if score judge_progress gc matches ..667 run function animated_java:judge/animations/wideneye2/play
execute if score judge_stand_signal gc matches 1.. run function gc:judge/__etick__/nested_execute_0
