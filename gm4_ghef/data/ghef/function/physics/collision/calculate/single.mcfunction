
# If this ball isn't moving, it can't collide with anything.
execute if score @s ghef.stopped matches 1 run return run function ghef:physics/collision/calculate/exit

# Create the collision list destination
data modify storage ghef:collision this_collisions set value []

# Mark this ghef
tag @s add ghef.compute_collision

# Transfer relevant variables from ghef
function ghef:physics/collision/helper/set_collision_vars

# Calculate the speed of the ghef squared (|v|^2)
scoreboard players operation $vsq ghef.col = $vx ghef.col
scoreboard players operation #vsq.t0 ghef.col = $vy ghef.col
scoreboard players operation #vsq.t1 ghef.col = $vz ghef.col
scoreboard players operation $vsq ghef.col *= $vx ghef.col
scoreboard players operation #vsq.t0 ghef.col *= $vy ghef.col
scoreboard players operation #vsq.t1 ghef.col *= $vz ghef.col
scoreboard players operation $vsq ghef.col += #vsq.t0 ghef.col
scoreboard players operation $vsq ghef.col += #vsq.t1 ghef.col
scoreboard players operation $vsq ghef.col /= $base ghef.col

# Run the collision checking on the polygons
execute as @e[type=marker,tag=ghef.polygon] run function ghef:physics/collision/shape/intersect

# Check for collisions with other ghefs
## NOTE: This is inefficient and does double the checks, to be reviewed
execute as @e[type=item_display,tag=ghef.ball,tag=!ghef.compute_collision] run function ghef:physics/collision/shape/ghef/intersect

# Store the count on the ghef
execute store result score @s ghef.ccount run data get storage ghef:collision this_collisions

# Cleanup
tag @s remove ghef.compute_collision
execute as @e[type=marker,tag=ghef.polygon] run function ghef:physics/collision/calculate/clear_variables