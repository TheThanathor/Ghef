
data modify storage ghef:collision next_collisions set value []

scoreboard players set #idx ghef.col 0
execute if data storage ghef:collision collisions[0] run function ghef:physics/collision/resolve/update/collisions/update_loop

data modify storage ghef:collision collisions set from storage ghef:collision next_collisions
data remove storage ghef:collision next_collisions