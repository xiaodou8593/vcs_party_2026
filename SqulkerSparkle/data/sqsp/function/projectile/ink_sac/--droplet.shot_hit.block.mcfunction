# execute positioned ~00 ~ ~00 unless entity @n[distance=..1,type=shulker] unless block ~ ~ ~ #sqsp:non_solid run summon shulker ~ ~ ~ {Color:5,NoAI:1b,Tags:["sqsp.proj"],Invulnerable:1b,DeathLootTable:""}
# execute positioned ~-1 ~ ~00 unless entity @n[distance=..1,type=shulker] unless block ~ ~ ~ #sqsp:non_solid run summon shulker ~ ~ ~ {Color:5,NoAI:1b,Tags:["sqsp.proj"],Invulnerable:1b,DeathLootTable:""}
# execute positioned ~00 ~ ~-1 unless entity @n[distance=..1,type=shulker] unless block ~ ~ ~ #sqsp:non_solid run summon shulker ~ ~ ~ {Color:5,NoAI:1b,Tags:["sqsp.proj"],Invulnerable:1b,DeathLootTable:""}
# execute positioned ~-1 ~ ~01 unless entity @n[distance=..1,type=shulker] unless block ~ ~ ~ #sqsp:non_solid run summon shulker ~ ~ ~ {Color:5,NoAI:1b,Tags:["sqsp.proj"],Invulnerable:1b,DeathLootTable:""}
# execute positioned ~01 ~ ~-1 unless entity @n[distance=..1,type=shulker] unless block ~ ~ ~ #sqsp:non_solid run summon shulker ~ ~ ~ {Color:5,NoAI:1b,Tags:["sqsp.proj"],Invulnerable:1b,DeathLootTable:""}
# execute positioned ~01 ~ ~00 unless entity @n[distance=..1,type=shulker] unless block ~ ~ ~ #sqsp:non_solid run summon shulker ~ ~ ~ {Color:5,NoAI:1b,Tags:["sqsp.proj"],Invulnerable:1b,DeathLootTable:""}
# execute positioned ~00 ~ ~01 unless entity @n[distance=..1,type=shulker] unless block ~ ~ ~ #sqsp:non_solid run summon shulker ~ ~ ~ {Color:5,NoAI:1b,Tags:["sqsp.proj"],Invulnerable:1b,DeathLootTable:""}
# execute positioned ~ ~-001 ~ unless entity @n[distance=..1,type=shulker] unless block ~ ~ ~ #sqsp:non_solid run summon shulker ~ ~ ~ {Color:5,NoAI:1b,Tags:["sqsp.proj"],Invulnerable:1b,DeathLootTable:""}
# execute positioned ~ ~0001 ~ unless entity @n[distance=..1,type=shulker] unless block ~ ~ ~ #sqsp:non_solid run summon shulker ~ ~ ~ {Color:5,NoAI:1b,Tags:["sqsp.proj"],Invulnerable:1b,DeathLootTable:""}
execute on origin on vehicle run data modify storage _ color set from entity @s data.color
execute positioned ~00 ~ ~00 unless block ~ ~ ~ #sqsp:non_solid run function sqsp:projectile/ink_sac/p/droplet.shot_hit.coloring with storage _
execute positioned ~-1 ~ ~00 unless block ~ ~ ~ #sqsp:non_solid run function sqsp:projectile/ink_sac/p/droplet.shot_hit.coloring with storage _
execute positioned ~00 ~ ~-1 unless block ~ ~ ~ #sqsp:non_solid run function sqsp:projectile/ink_sac/p/droplet.shot_hit.coloring with storage _
execute positioned ~-1 ~ ~01 unless block ~ ~ ~ #sqsp:non_solid run function sqsp:projectile/ink_sac/p/droplet.shot_hit.coloring with storage _
execute positioned ~01 ~ ~-1 unless block ~ ~ ~ #sqsp:non_solid run function sqsp:projectile/ink_sac/p/droplet.shot_hit.coloring with storage _
execute positioned ~01 ~ ~00 unless block ~ ~ ~ #sqsp:non_solid run function sqsp:projectile/ink_sac/p/droplet.shot_hit.coloring with storage _
execute positioned ~00 ~ ~01 unless block ~ ~ ~ #sqsp:non_solid run function sqsp:projectile/ink_sac/p/droplet.shot_hit.coloring with storage _
execute positioned ~ ~-001 ~ unless block ~ ~ ~ #sqsp:non_solid run function sqsp:projectile/ink_sac/p/droplet.shot_hit.coloring with storage _
execute positioned ~ ~0001 ~ unless block ~ ~ ~ #sqsp:non_solid run function sqsp:projectile/ink_sac/p/droplet.shot_hit.coloring with storage _
kill @s