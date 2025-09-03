
execute unless data storage ghef:collision collisions[0].all[0].ghef_id run return run function ghef:physics/collision/resolve/update/collisions/update_inner_skip
execute store result score #ghef_id ghef.col run data get storage ghef:collision collisions[0].all[0].ghef_id

# Unless we are $best or $ghef_id, we should skip doing anything
execute unless score #ghef_id ghef.col = $best ghef.col unless score #ghef_id ghef.col = $ghef_hit ghef.col run return run function ghef:physics/collision/resolve/update/collisions/update_inner_skip

# In this case, we need to now remove this collision as it is now invalid
data remove storage ghef:collision collisions[0].all[0]

# See if we have any left to process
scoreboard players remove #jdx ghef.col 1
execute if score #jdx ghef.col matches 1.. run return run function ghef:physics/collision/resolve/update/collisions/update_inner_loop
