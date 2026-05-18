#CMD4440001:dictator  CMD4440002:jester  CMD4440003:revolutionist  CMD4440004:noble  CMD4440005:assassin  CMD4440006:clergy  CMD4440007:crowd  CMD4440008:vote  CMD4440009:abstain
execute as @a run scoreboard players operation @s vote_display = @s vote
data modify storage dictator:pools daytimePool set value [{}]
tag @a remove have_voted
tag @a remove have_discarded
scoreboard players operation @a discard_times = $discardcount int
scoreboard players set $gamepause boolean 0