
## Data Structure
# 
# maps {
# 	map_name: {
# 		center: float[3]
#		collision_map: ({points: float[3][], normal: float[3], edges: float[3][], edge_squared: float[4], edge_normals: float[3][]}) []
# 	}
# }

## TODO
# - Need to create some sort of center preset per map.
# - All coordinates stored in NBT are *absolute* but when transferred to entities become local coordinates based on the above entity.

# Unload any entities used for a previous map, if it exists
execute as @e[type=marker,tag=ghef.map_center,limit=1] at @s run function ghef:physics/collision/map/unload

## TODO: Change to a choice depending on the input variable $(map)
# Load the new map center

### TEMPORARY
scoreboard players set $map.x ghef.game 20000
scoreboard players set $map.y ghef.game -60000
scoreboard players set $map.z ghef.game -3000
### TEMPORARY
#$execute store result score $map.x ghef.game run data get storage ghef:collision maps.$(map).center[0] 1000
#$execute store result score $map.y ghef.game run data get storage ghef:collision maps.$(map).center[1] 1000
#$execute store result score $map.z ghef.game run data get storage ghef:collision maps.$(map).center[2] 1000

# Create the new map center
execute summon marker run function ghef:physics/collision/map/create_center


# Grab the map's collision map and run through it
$data modify storage ghef:collision colmap set from storage ghef:collision maps.$(map).collision_map
execute if data storage ghef:collision colmap[0] at @e[type=marker,tag=ghef.map_center,limit=1] summon marker run function ghef:physics/collision/map/load_loop

data remove storage ghef:collision colmap
