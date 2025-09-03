
# If there's no minimum hit for this ghef, go next.
execute unless data storage ghef:collision col_copy[0].min run return run function ghef:physics/collision/resolve/sort/get_first_collision_exit
execute store result score #cur ghef.col run data get storage ghef:collision col_copy[0].min.time

scoreboard players operation #min ghef.col < #cur ghef.col

# Store the newest best if it exists
execute if score #min ghef.col = #cur ghef.col run data modify storage ghef:collision best set from storage ghef:collision col_copy[0].min
execute if score #min ghef.col = #cur ghef.col run scoreboard players operation $best ghef.col = #idx ghef.col

scoreboard players add #idx ghef.col 1
data remove storage ghef:collision col_copy[0]

execute if data storage ghef:collision col_copy[0] run function ghef:physics/collision/resolve/sort/get_first_collision_loop
