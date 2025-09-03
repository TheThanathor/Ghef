
# Assign all ghefs a unique ID for this cycle
execute store result score @s ghef.col.id run scoreboard players add $id ghef.col.id 1

# Remove any recompute markers
tag @s remove ghef.recompute
tag @s remove ghef.collide

# If this ghef is marked as stopped, it's velocity is not being processed, so we do not need to calculate any collisions for it.
execute if score @s ghef.stopped matches 1 run return run data modify storage ghef:collision collisions append value {all:[],min_id:-1}

# Calculate all collisions for this ghef and the collision package
function ghef:physics/collision/calculate/single
function ghef:physics/collision/resolve/update/collisions/create_package

# Add the collisions to the collisions array
data modify storage ghef:collision collisions append from storage ghef:collision package

# Clear the variables
data remove storage ghef:collision package
data remove storage ghef:collision index

