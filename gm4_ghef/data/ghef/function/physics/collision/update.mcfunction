
# Update the visual position
execute store result entity @s Pos[0] double 0.001 run scoreboard players get @s ghef.pos.x
execute store result entity @s Pos[1] double 0.001 run scoreboard players get @s ghef.pos.y
execute store result entity @s Pos[2] double 0.001 run scoreboard players get @s ghef.pos.z

# Test to see if it stops
# function ghef:physics/collision/resolve/update/test_stop