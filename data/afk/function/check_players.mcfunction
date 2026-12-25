# Step 1) Run once per second, reset the clock back to 0
scoreboard players set .clock afk.clock 0

# Step 2) Assume time freeze, then prove otherwise
scoreboard players set .want afk.want 0

# Step 3) For each player, sample rotation into current slots
execute as @a run execute store result score @s afk.cyaw run data get entity @s Rotation[0] 100
execute as @a run execute store result score @s afk.cpitch run data get entity @s Rotation[1] 100

# Step 4) If rotation changed since last sample (either axis), mark player as active
execute as @a unless score @s afk.cyaw = @s afk.yaw run function afk:mark_active
execute as @a unless score @s afk.cpitch = @s afk.pitch run function afk:mark_active

# Step 5) If still not marked active this second, increment AFK timer
execute as @a if score @s afk.cyaw = @s afk.yaw if score @s afk.cpitch = @s afk.pitch run scoreboard players add @s afk.timer 20

# Step 6) If AFK timer crosses threshold, tag and team them AFK
execute as @a if score @s afk.timer matches 6000.. run function afk:mark_afk

# Step 7) If any non-AFK player exists, we want daylight to run
execute if entity @a[tag=!afk] run scoreboard players set .want afk.want 1

# Step 8) Apply daylight state only when it changes (prevents spam)
execute if score .want afk.want matches 1 if score .state afk.daystate matches 0 run function afk:day_on
execute if score .want afk.want matches 0 if score .state afk.daystate matches 1 run function afk:day_off 