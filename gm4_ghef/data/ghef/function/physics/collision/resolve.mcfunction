
scoreboard players operation @e[type=item_display,tag=ghef.ball,scores={ghef.stopped=0}] ghef.vel.y -= $gravity ghef.col

# Calculate the next positions and velocities for all ghefs
function ghef:physics/collision/resolve/start

execute as @e[type=item_display,tag=ghef.ball] run function ghef:physics/collision/update