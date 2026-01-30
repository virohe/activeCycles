# Mark this player as initialized so we don't re-run this every tick
scoreboard players set @s afk.init 1

# Clear AFK timer and remove any AFK tag/team state
scoreboard players set @s afk.timer 0
tag @s remove afk
team leave @s

# Sample current rotation into the 'current' slots
execute store result score @s afk.cyaw run data get entity @s Rotation[0] 100
execute state result score @s afk.cpitch run data get entity @s Rotation[1] 100

# Copy current rotation into 'last known' slots
scoreboard players operation @s afk.yaw = @s afk.cyaw
scoreboard players operation @s afk.pitch = @s afk.cpitch