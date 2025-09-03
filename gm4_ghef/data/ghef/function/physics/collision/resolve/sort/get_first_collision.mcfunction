
scoreboard players set $ghef_hit ghef.col -1
scoreboard players set $hit_time ghef.col -1
scoreboard players set $best ghef.col -1
scoreboard players set #min ghef.col 2147483647
scoreboard players set #idx ghef.col 0

# Find the minimum collision time
data modify storage ghef:collision col_copy set from storage ghef:collision collisions
execute if data storage ghef:collision col_copy[0] run function ghef:physics/collision/resolve/sort/get_first_collision_loop

execute if score $best ghef.col matches -1 run return fail

# Re-adjust the time to fit with the relative time frame
scoreboard players operation $hit_time ghef.col = #min ghef.col
# scoreboard players operation $hit_time ghef.col += $tick_time ghef.col
# scoreboard players operation $hit_time ghef.col -= $timestep ghef.col

execute if data storage ghef:collision best.ghef_id store result score $ghef_hit ghef.col run data get storage ghef:collision best.ghef_id

execute store result score $hitnx ghef.col run data get storage ghef:collision best.normal[0] 1000
execute store result score $hitny ghef.col run data get storage ghef:collision best.normal[1] 1000
execute store result score $hitnz ghef.col run data get storage ghef:collision best.normal[2] 1000

execute as @e[type=item_display,tag=ghef.ball] if score @s ghef.col.id = $best ghef.col run tag @s add ghef.collide
execute as @e[type=item_display,tag=ghef.ball] if score @s ghef.col.id = $ghef_hit ghef.col run tag @s add ghef.collide

data remove storage ghef:collision best
data remove storage ghef:collision col_copy