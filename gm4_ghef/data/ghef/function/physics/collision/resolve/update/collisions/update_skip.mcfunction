
scoreboard players add #idx ghef.col 1
data modify storage ghef:collision next_collisions append from storage ghef:collision collisions[0]
data remove storage ghef:collision collisions[0]

execute if data storage ghef:collision collisions[0] run function ghef:physics/collision/resolve/update/collisions/update_loop