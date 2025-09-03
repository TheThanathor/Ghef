
say empty skip

execute store result score #time ghef.col run data get storage ghef:collision collisions[0].min.time
execute if score #time ghef.col matches 0 run return run function ghef:physics/collision/resolve/update/collisions/update_skip

scoreboard players add #idx ghef.col 1

data remove storage ghef:collision collisions[0]
data modify storage ghef:collision next_collisions append value {all:[],min_id:-1}

execute if data storage ghef:collision collisions[0] run function ghef:physics/collision/resolve/update/collisions/update_loop