
tellraw @a [{"text":"update loop ","color":"#0099ff"},{"score":{"name":"#idx","objective":"ghef.col"}}," ",{"score":{"name":"$best","objective":"ghef.col"},"color":"#fff70f"}]

# We don't need to process the collisions for the hit ghef or the hitting ghef
execute if score #idx ghef.col = $best ghef.col run return run function ghef:physics/collision/resolve/update/collisions/update_skip
execute if score #idx ghef.col = $ghef_hit ghef.col run return run function ghef:physics/collision/resolve/update/collisions/update_skip
execute as @e[type=item_display,tag=ghef.ball,scores={ghef.stopped=1}] if score @s ghef.col.id = #idx ghef.col run return run function ghef:physics/collision/resolve/update/collisions/update_empty_skip

# Re-add the old minimum back into the list
data modify storage ghef:collision collisions[0].all append from storage ghef:collision collisions[0].min

# We need to go through the list, remove the collisions relating to $best or $ghef_hit
execute store result score #jdx ghef.col run data get storage ghef:collision collisions[0].all
execute if score #jdx ghef.col matches 1.. run function ghef:physics/collision/resolve/update/collisions/update_inner_loop

# Then we need to add in the new possible collisions with these other ghefs
# Set the collision vars
execute as @e[type=item_display,tag=ghef.ball] if score @s ghef.col.id = #idx ghef.col run function ghef:physics/collision/helper/set_collision_vars

# Find the collisions with the colliding ghef(s)
data modify storage ghef:collision this_collisions set value []
execute as @e[type=item_display,tag=ghef.ball,tag=ghef.collide] run function ghef:physics/collision/shape/ghef/intersect

# Append the new collisions to the list
data modify storage ghef:collision collisions[0].all append from storage ghef:collision this_collisions[]

# If we don't have any collisions, we just exit now.
execute unless data storage ghef:collision collisions[0].all[0] run return run function ghef:physics/collision/resolve/update/collisions/update_empty_skip

# Find the minimum and register it
function ghef:physics/collision/resolve/update/collisions/sort/get_first
execute store result storage ghef:collision collisions[0].min_id int 1 run scoreboard players get $min_id ghef.col
data modify storage ghef:collision index set value {list: "collisions[0].all", out: "collisions[0].min"}
execute store result storage ghef:collision index.index int 1 run scoreboard players get $min_id ghef.col
function ghef:physics/collision/helper/get_remove_index with storage ghef:collision index

# Move to the new list
data modify storage ghef:collision next_collisions append from storage ghef:collision collisions[0]
data remove storage ghef:collision collisions[0]

# Continue updating
scoreboard players add #idx ghef.col 1
execute if data storage ghef:collision collisions[0] run return run function ghef:physics/collision/resolve/update/collisions/update_loop
