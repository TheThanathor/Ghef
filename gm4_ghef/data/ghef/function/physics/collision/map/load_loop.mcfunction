
tag @s add ghef.polygon

scoreboard players set @s ghef.col.is_quad 0
execute if data storage ghef:collision colmap[0].points[3] run scoreboard players set @s ghef.col.is_quad 1

# Transfer the point data to objectives
execute store result score @s ghef.col.p0.x run data get storage ghef:collision colmap[0].points[0][0] 1000
execute store result score @s ghef.col.p0.y run data get storage ghef:collision colmap[0].points[0][1] 1000
execute store result score @s ghef.col.p0.z run data get storage ghef:collision colmap[0].points[0][2] 1000

execute store result score @s ghef.col.p1.x run data get storage ghef:collision colmap[0].points[1][0] 1000
execute store result score @s ghef.col.p1.y run data get storage ghef:collision colmap[0].points[1][1] 1000
execute store result score @s ghef.col.p1.z run data get storage ghef:collision colmap[0].points[1][2] 1000

execute store result score @s ghef.col.p2.x run data get storage ghef:collision colmap[0].points[2][0] 1000
execute store result score @s ghef.col.p2.y run data get storage ghef:collision colmap[0].points[2][1] 1000
execute store result score @s ghef.col.p2.z run data get storage ghef:collision colmap[0].points[2][2] 1000

execute if score @s ghef.col.is_quad matches 1 store result score @s ghef.col.p3.x run data get storage ghef:collision colmap[0].points[3][0] 1000
execute if score @s ghef.col.is_quad matches 1 store result score @s ghef.col.p3.y run data get storage ghef:collision colmap[0].points[3][1] 1000
execute if score @s ghef.col.is_quad matches 1 store result score @s ghef.col.p3.z run data get storage ghef:collision colmap[0].points[3][2] 1000

# Localize coordinates to map
scoreboard players operation @s ghef.col.p0.x -= $map.x ghef.game
scoreboard players operation @s ghef.col.p0.y -= $map.y ghef.game
scoreboard players operation @s ghef.col.p0.z -= $map.z ghef.game

scoreboard players operation @s ghef.col.p1.x -= $map.x ghef.game
scoreboard players operation @s ghef.col.p1.y -= $map.y ghef.game
scoreboard players operation @s ghef.col.p1.z -= $map.z ghef.game

scoreboard players operation @s ghef.col.p2.x -= $map.x ghef.game
scoreboard players operation @s ghef.col.p2.y -= $map.y ghef.game
scoreboard players operation @s ghef.col.p2.z -= $map.z ghef.game

execute if score @s ghef.col.is_quad matches 1 run scoreboard players operation @s ghef.col.p3.x -= $map.x ghef.game
execute if score @s ghef.col.is_quad matches 1 run scoreboard players operation @s ghef.col.p3.y -= $map.y ghef.game
execute if score @s ghef.col.is_quad matches 1 run scoreboard players operation @s ghef.col.p3.z -= $map.z ghef.game

# Transfer the edge data to objectives
execute store result score @s ghef.col.e0.x run data get storage ghef:collision colmap[0].edges[0][0] 1000
execute store result score @s ghef.col.e0.y run data get storage ghef:collision colmap[0].edges[0][1] 1000
execute store result score @s ghef.col.e0.z run data get storage ghef:collision colmap[0].edges[0][2] 1000

execute store result score @s ghef.col.e1.x run data get storage ghef:collision colmap[0].edges[1][0] 1000
execute store result score @s ghef.col.e1.y run data get storage ghef:collision colmap[0].edges[1][1] 1000
execute store result score @s ghef.col.e1.z run data get storage ghef:collision colmap[0].edges[1][2] 1000

execute store result score @s ghef.col.e2.x run data get storage ghef:collision colmap[0].edges[2][0] 1000
execute store result score @s ghef.col.e2.y run data get storage ghef:collision colmap[0].edges[2][1] 1000
execute store result score @s ghef.col.e2.z run data get storage ghef:collision colmap[0].edges[2][2] 1000

execute if score @s ghef.col.is_quad matches 1 store result score @s ghef.col.e3.x run data get storage ghef:collision colmap[0].edges[3][0] 1000
execute if score @s ghef.col.is_quad matches 1 store result score @s ghef.col.e3.y run data get storage ghef:collision colmap[0].edges[3][1] 1000
execute if score @s ghef.col.is_quad matches 1 store result score @s ghef.col.e3.z run data get storage ghef:collision colmap[0].edges[3][2] 1000

# Transfer the edge normal data to objectives
execute store result score @s ghef.col.en0.x run data get storage ghef:collision colmap[0].edge_normals[0][0] 1000
execute store result score @s ghef.col.en0.y run data get storage ghef:collision colmap[0].edge_normals[0][1] 1000
execute store result score @s ghef.col.en0.z run data get storage ghef:collision colmap[0].edge_normals[0][2] 1000

execute store result score @s ghef.col.en1.x run data get storage ghef:collision colmap[0].edge_normals[1][0] 1000
execute store result score @s ghef.col.en1.y run data get storage ghef:collision colmap[0].edge_normals[1][1] 1000
execute store result score @s ghef.col.en1.z run data get storage ghef:collision colmap[0].edge_normals[1][2] 1000

execute store result score @s ghef.col.en2.x run data get storage ghef:collision colmap[0].edge_normals[2][0] 1000
execute store result score @s ghef.col.en2.y run data get storage ghef:collision colmap[0].edge_normals[2][1] 1000
execute store result score @s ghef.col.en2.z run data get storage ghef:collision colmap[0].edge_normals[2][2] 1000

execute if score @s ghef.col.is_quad matches 1 store result score @s ghef.col.en3.x run data get storage ghef:collision colmap[0].edge_normals[3][0] 1000
execute if score @s ghef.col.is_quad matches 1 store result score @s ghef.col.en3.y run data get storage ghef:collision colmap[0].edge_normals[3][1] 1000
execute if score @s ghef.col.is_quad matches 1 store result score @s ghef.col.en3.z run data get storage ghef:collision colmap[0].edge_normals[3][2] 1000

# Transfer the normal data to objectives
execute store result score @s ghef.col.u.x run data get storage ghef:collision colmap[0].normal[0] 1000
execute store result score @s ghef.col.u.y run data get storage ghef:collision colmap[0].normal[1] 1000
execute store result score @s ghef.col.u.z run data get storage ghef:collision colmap[0].normal[2] 1000

# Transfer the squared lengths data to objectives
execute store result score @s ghef.col.esq0 run data get storage ghef:collision colmap[0].edge_squared[0] 1000
execute store result score @s ghef.col.esq1 run data get storage ghef:collision colmap[0].edge_squared[1] 1000
execute store result score @s ghef.col.esq2 run data get storage ghef:collision colmap[0].edge_squared[2] 1000
execute if score @s ghef.col.is_quad matches 1 store result score @s ghef.col.esq3 run data get storage ghef:collision colmap[0].edge_squared[3] 1000

data remove storage ghef:collision colmap[0]
execute if data storage ghef:collision colmap[0] at @s summon marker run function ghef:physics/collision/map/load_loop