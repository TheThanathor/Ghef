
execute store result score #min_test ghef.col run data get storage ghef:collision sort[0].time
scoreboard players operation #min ghef.col < #min_test ghef.col

execute if score #min ghef.col = #min_test ghef.col run scoreboard players operation $min_id ghef.col = #idx ghef.col

data remove storage ghef:collision sort[0]
scoreboard players add #idx ghef.col 1
execute if score #idx ghef.col < #len ghef.col run function ghef:physics/collision/resolve/update/collisions/sort/loop