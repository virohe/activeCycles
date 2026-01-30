# Increment a global clock every tick (20 times per second)
scoreboard players add .clock afk.clock 1

# Initialize new players (runs only once per player ever)
execute as @a unless score @s afk.init matches 1 run function afk:init_player

# once per second (20 ticks), run the expensive work
execute if score .clock afk.clock matches 20.. run function afk:check_players