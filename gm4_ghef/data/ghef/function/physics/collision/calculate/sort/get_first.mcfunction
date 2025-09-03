
scoreboard players set $min_id ghef.col -1

execute store result score #len ghef.col run data get storage ghef:collision this_collisions
execute if score #len ghef.col matches ..1 run return run scoreboard players operation $min_id ghef.col += #len ghef.col

data modify storage ghef:collision sort set from storage ghef:collision this_collisions
scoreboard players set #min ghef.col 2147483647

tellraw @a ["sort", {"nbt":"this_collisions","storage":"ghef:collision"}]

scoreboard players set #idx ghef.col 0
function ghef:physics/collision/calculate/sort/loop

tellraw @a ["sortdone", {"score":{"name": "#len","objective": "ghef.col"}}]