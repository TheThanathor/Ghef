
scoreboard players set $min_id ghef.col -1

execute store result score #len ghef.col run data get storage ghef:collision collisions[0].all
execute if score #len ghef.col matches ..1 run return run scoreboard players operation $min_id ghef.col += #len ghef.col

data modify storage ghef:collision sort set from storage ghef:collision collisions[0].all
scoreboard players set #min ghef.col 2147483647

scoreboard players set #idx ghef.col 0
function ghef:physics/collision/resolve/update/collisions/sort/loop