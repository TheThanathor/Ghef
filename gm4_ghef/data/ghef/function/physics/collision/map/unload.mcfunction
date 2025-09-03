
# Reset the map center values
scoreboard players reset $map.x ghef.game
scoreboard players reset $map.y ghef.game
scoreboard players reset $map.z ghef.game

# Kill any collision markers
kill @e[type=marker,tag=ghef.polygon]

# Kill the map center entity
kill @s

# Unload the chunk we were being stored in
forceload remove ~ ~

# Re-add 0, 0 just in case
forceload add 0 0
