execute if block ~ ~ ~ #sqsp:ink run function sqsp:projectile/ink_sac/p/droplet.shot_hit.cover

$execute unless block ~ ~ ~ #sqsp:plain run setblock ~ ~ ~ $(color)_glazed_terracotta
$execute if block ~ ~ ~ #sqsp:plain run setblock ~ ~ ~ $(color)_terracotta
$scoreboard players add $(color) sqsp.data 1