
scoreboard players set @e[type=item_display,tag=ghef.recompute] ghef.stopped 0

scoreboard players remove $tick_time ghef.col 1

# Recalculate all collisions for those marked with the recompute tag
tellraw @a [{"nbt":"collisions","storage":"ghef:collision"}]
execute as @e[type=item_display,tag=ghef.ball] if score @s ghef.col.id = $best ghef.col run function ghef:physics/collision/resolve/update/test_stop
execute as @e[type=item_display,tag=ghef.ball,tag=ghef.recompute] run function ghef:physics/collision/resolve/update/collisions/recompute
tellraw @a [{"nbt":"collisions","storage":"ghef:collision"}]

tellraw @a [{"text":"slide ","color":"#26ffdb"},{"score": {"name": "$best","objective": "ghef.col"},"color":"#fff943"}," ",{"score": {"name": "@e[tag=ghef.recompute,limit=1]","objective": "ghef.stopped"},"color":"#ff6c43"},"\n", {"nbt":"collisions","storage": "ghef:collision","color":"gray"}]

# Update all other collision lists
function ghef:physics/collision/resolve/update/collisions/update

tag @e[type=item_display,tag=ghef.collide] remove ghef.collide
tag @e[type=item_display,tag=ghef.recompute] remove ghef.recompute

execute if score $tick_time ghef.col matches 1.. run return run function ghef:physics/collision/resolve/loop
function ghef:physics/collision/resolve/finish