
say skip normal

# Update time
# scoreboard players set #ntime gh
execute store result score #ntime ghef.col run data get storage ghef:collision collisions[0].all[0].time
execute store result storage ghef:collision collisions[0].all[0].time int 1 run scoreboard players operation #ntime ghef.col -= $hit_time ghef.col

# Shift collision to the back
data modify storage ghef:collision collisions[0].all append from storage ghef:collision collisions[0].all[0]
data remove storage ghef:collision collisions[0].all[0]

scoreboard players remove #jdx ghef.col 1
execute if score #jdx ghef.col matches 1.. run function ghef:physics/collision/resolve/update/collisions/update_inner_loop
