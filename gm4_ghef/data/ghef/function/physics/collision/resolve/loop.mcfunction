
# Calculate the ghef id that has the first collision
scoreboard players reset * ghef.ccount
function ghef:physics/collision/resolve/sort/get_first_collision

tellraw @a [{"text":">>>> ","color":"white"},{"text": "cycle ","color":"yellow"},{"score":{"name": "$best","objective": "ghef.col"},"color":"#fff70f"},", ",{"score":{"name": "$ghef_hit","objective": "ghef.col"},"color":"#ffa70f"},", ",{"score":{"name": "$hit_time","objective": "ghef.col"},"color":"#43ff59"},", ",{"score":{"name": "$tick_time","objective": "ghef.col"},"color":"#20b531"},"\n", {"nbt":"collisions","storage": "ghef:collision","color":"gray"}]

execute if score $best ghef.col matches -1 run return run function ghef:physics/collision/resolve/finish

# tellraw @a [{"score":{"name": "$best","objective": "ghef.col"}}]

# Otherwise, adjust the remaining tick time
# By design, $hit_time should never be more than $tick_time, so this should always be positive
scoreboard players operation $tick_time ghef.col -= $hit_time ghef.col

# Step all the ghefs not related to collisions forward
execute if score $hit_time ghef.col matches 1.. as @e[type=item_display,tag=ghef.ball] run function ghef:physics/collision/resolve/update/step

# If two ghefs collided, process their collision separately
execute if score $hit_time ghef.col matches 1.. unless score $ghef_hit ghef.col matches -1 run function ghef:physics/collision/resolve/update/collide_ghef

# Otherwise, resolve the collision for the ghef with id $best against a polygon
execute if score $ghef_hit ghef.col matches -1 as @e[type=item_display,tag=ghef.collide,limit=1] run function ghef:physics/collision/resolve/update/collide_wall

execute if score $hit_time ghef.col matches ..0 run return run function ghef:physics/collision/resolve/next_stop

# Continue checking for collisions if there's time left
execute if score $tick_time ghef.col matches 1.. run return run function ghef:physics/collision/resolve/next

# Otherwise, we have ran out of time.
function ghef:physics/collision/resolve/finish