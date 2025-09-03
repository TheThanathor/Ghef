
# Calculate a new collision package
data modify storage ghef:collision package set value {}
data modify storage ghef:collision index set value {list: "this_collisions", out: "package.min"}
tellraw @a ["COLLISIONS1 ", {"nbt":"this_collisions","storage":"ghef:collision"}]
function ghef:physics/collision/calculate/sort/get_first
execute store result storage ghef:collision package.min_id int 1 run scoreboard players get $min_id ghef.col
execute store result storage ghef:collision index.index int 1 run scoreboard players get $min_id ghef.col
function ghef:physics/collision/helper/get_remove_index with storage ghef:collision index
data modify storage ghef:collision package.all set from storage ghef:collision this_collisions
tellraw @a ["COLLISIONS2 ", {"nbt":"package","storage":"ghef:collision"}]