# execute positioned ~00 ~ ~00 unless entity @n[distance=..1,type=shulker] unless block ~ ~ ~ #sqsp:non_solid run summon shulker ~ ~ ~ {Color:5,NoAI:1b,Tags:["sqsp.proj"],Invulnerable:1b,DeathLootTable:""}
# execute positioned ~-1 ~ ~00 unless entity @n[distance=..1,type=shulker] unless block ~ ~ ~ #sqsp:non_solid run summon shulker ~ ~ ~ {Color:5,NoAI:1b,Tags:["sqsp.proj"],Invulnerable:1b,DeathLootTable:""}
# execute positioned ~00 ~ ~-1 unless entity @n[distance=..1,type=shulker] unless block ~ ~ ~ #sqsp:non_solid run summon shulker ~ ~ ~ {Color:5,NoAI:1b,Tags:["sqsp.proj"],Invulnerable:1b,DeathLootTable:""}
# execute positioned ~-1 ~ ~01 unless entity @n[distance=..1,type=shulker] unless block ~ ~ ~ #sqsp:non_solid run summon shulker ~ ~ ~ {Color:5,NoAI:1b,Tags:["sqsp.proj"],Invulnerable:1b,DeathLootTable:""}
# execute positioned ~01 ~ ~-1 unless entity @n[distance=..1,type=shulker] unless block ~ ~ ~ #sqsp:non_solid run summon shulker ~ ~ ~ {Color:5,NoAI:1b,Tags:["sqsp.proj"],Invulnerable:1b,DeathLootTable:""}
# execute positioned ~01 ~ ~00 unless entity @n[distance=..1,type=shulker] unless block ~ ~ ~ #sqsp:non_solid run summon shulker ~ ~ ~ {Color:5,NoAI:1b,Tags:["sqsp.proj"],Invulnerable:1b,DeathLootTable:""}
# execute positioned ~00 ~ ~01 unless entity @n[distance=..1,type=shulker] unless block ~ ~ ~ #sqsp:non_solid run summon shulker ~ ~ ~ {Color:5,NoAI:1b,Tags:["sqsp.proj"],Invulnerable:1b,DeathLootTable:""}
# execute positioned ~ ~-001 ~ unless entity @n[distance=..1,type=shulker] unless block ~ ~ ~ #sqsp:non_solid run summon shulker ~ ~ ~ {Color:5,NoAI:1b,Tags:["sqsp.proj"],Invulnerable:1b,DeathLootTable:""}
# execute positioned ~ ~0001 ~ unless entity @n[distance=..1,type=shulker] unless block ~ ~ ~ #sqsp:non_solid run summon shulker ~ ~ ~ {Color:5,NoAI:1b,Tags:["sqsp.proj"],Invulnerable:1b,DeathLootTable:""}
#say hit player

execute on attacker run tag @s add attacker
execute on vehicle on passengers if entity @s[type=player] run damage @s 1 arrow by @p[tag=attacker]
execute on attacker on vehicle run data modify storage _ color set from entity @s data.color
    function sqsp:projectile/ink_sac/p/droplet.shot_hit.player.score with storage _
tag @a remove attacker
