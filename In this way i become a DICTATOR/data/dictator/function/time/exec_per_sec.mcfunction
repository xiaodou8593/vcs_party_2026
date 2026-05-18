#每秒执行一次
execute if score $stage int matches 1 store result bossbar dictator:discuss value run scoreboard players remove $current_time int 1
execute if score $stage int matches 2 store result bossbar dictator:vote value run scoreboard players remove $current_time int 1
execute if score $stage int matches 3 store result bossbar dictator:discard value run scoreboard players remove $current_time int 1
schedule function dictator:time/exec_per_sec 1s