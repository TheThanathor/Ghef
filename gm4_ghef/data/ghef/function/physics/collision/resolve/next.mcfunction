
scoreboard players set @e[type=item_display,tag=ghef.recompute] ghef.stopped 0

# Recalculate all collisions for those marked with the recompute tag
execute as @e[type=item_display,tag=ghef.ball,tag=ghef.recompute] run function ghef:physics/collision/resolve/update/collisions/recompute

# Update all other collision lists
function ghef:physics/collision/resolve/update/collisions/update

tag @e[type=item_display,tag=ghef.collide] remove ghef.collide
tag @e[type=item_display,tag=ghef.recompute] remove ghef.recompute

execute if score $tick_time ghef.col matches 1.. run return run function ghef:physics/collision/resolve/loop
function ghef:physics/collision/resolve/finish




