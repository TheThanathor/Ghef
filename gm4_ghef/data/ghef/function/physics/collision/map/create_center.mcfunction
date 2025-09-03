
tag @s add ghef.map_center

execute store result entity @s Pos[0] double 0.001 run scoreboard players get $map.x ghef.game
execute store result entity @s Pos[1] double 0.001 run scoreboard players get $map.y ghef.game
execute store result entity @s Pos[2] double 0.001 run scoreboard players get $map.z ghef.game

execute at @s run forceload add ~ ~