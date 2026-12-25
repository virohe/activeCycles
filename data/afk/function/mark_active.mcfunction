# Reset AFK timer
scoreboard players set @s afk.timer 0

# Update last known rotation to current rotation
scoreboard players operation @s afk.yaw = @s afk.cyaw
scoreboard players operation @s afk.pitch = @s afk.cpitch

# Remove AFK tag and team if present
tag @s remove afk
team leave @s