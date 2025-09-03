
# Remove any lingering previous data
data modify storage ghef:collision collisions set value []

scoreboard players operation $tick_time ghef.col = $timestep ghef.col

scoreboard players reset * ghef.col.id
scoreboard players set $id ghef.col.id -1

# Complete the precalculation and setup for the ghefs
execute as @e[type=item_display,tag=ghef.ball] run function ghef:physics/collision/resolve/precalculate

# Start the collision loop
function ghef:physics/collision/resolve/loop