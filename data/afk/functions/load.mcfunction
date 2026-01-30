# One-time init marker + AFK timer
scoreboard objectives add afk.init dummy
scoreboard objectives add afk.timer dummy

# Last known rotation
scoreboard objectives add afk.yaw dummy
scoreboard objectives add afk.pitch dummy

# Current sampled rotation (temporary)
scoreboard objectives add afk.cyaw dummy
scoreboard objectives add afk.cpitch dummy

# Clock and Daylight state
scoreboard objectives add afk.clock dummy
scoreboard objectives add afk.daystate dummy
scoreboard objectives add afk.want dummy

# Team for tablist prefix
team add afk_team
team modify afk_team prefix " [AFK] "
team modify afk_team color gray

# Start freeze until active player detected
gamerule doDaylightCycle false
scoreboard players set .state afk.daystate 0