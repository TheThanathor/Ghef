
## Used to fully recompute a ghef's collision list

# tellraw @a ["before ", {"nbt":"collisions","storage": "ghef:collision"}]
tellraw @a [{"text":"recompute ","color":"#f26df5"},{"score": {"name": "@s","objective": "ghef.col.id"},"color":"#fff943"}]

# If this ghef is marked as stopped, it's velocity is not being processed, so we do not need to calculate any collisions for it.
execute if score @s ghef.stopped matches 1 run data modify storage ghef:collision package set value {all:[],min_id:-1}

# Calculate all collisions for this ghef and create the package
execute if score @s ghef.stopped matches 0 run function ghef:physics/collision/calculate/single
execute if score @s ghef.stopped matches 0 run function ghef:physics/collision/resolve/update/collisions/create_package

# Add the collisions to the collisions array
data modify storage ghef:collision index set value {list: "collisions", replace: "package"}
execute store result storage ghef:collision index.index int 1 run scoreboard players get @s ghef.col.id
function ghef:physics/collision/helper/replace_index with storage ghef:collision index

# tellraw @a ["after ", {"nbt":"collisions","storage": "ghef:collision"}]

# Clear the variables
data remove storage ghef:collision package
data remove storage ghef:collision index