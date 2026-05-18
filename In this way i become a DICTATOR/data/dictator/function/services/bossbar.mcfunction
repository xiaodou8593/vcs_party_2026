bossbar set dictator:discuss players @a
bossbar set dictator:vote players @a
bossbar set dictator:discard players @a
execute if score $stage int matches 1 run bossbar set dictator:discuss visible true
execute if score $stage int matches 2 run bossbar set dictator:vote visible true
execute if score $stage int matches 3 run bossbar set dictator:discard visible true
execute unless score $stage int matches 1 run bossbar set dictator:discuss visible false
execute unless score $stage int matches 2 run bossbar set dictator:vote visible false
execute unless score $stage int matches 3 run bossbar set dictator:discard visible false