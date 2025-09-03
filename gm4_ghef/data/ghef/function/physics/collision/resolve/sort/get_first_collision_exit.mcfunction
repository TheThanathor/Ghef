
# If we're exiting, it means that we don't care about this ghef and to just continue
scoreboard players add #idx ghef.col 1
data remove storage ghef:collision col_copy[0]
execute if data storage ghef:collision col_copy[0] run function ghef:physics/collision/resolve/sort/get_first_collision_loop