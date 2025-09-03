
# Transfer relevant variables from ghef
scoreboard players operation $cx ghef.col = @s ghef.pos.x
scoreboard players operation $cy ghef.col = @s ghef.pos.y
scoreboard players operation $cz ghef.col = @s ghef.pos.z
scoreboard players operation $vx ghef.col = @s ghef.vel.x
scoreboard players operation $vy ghef.col = @s ghef.vel.y
scoreboard players operation $vz ghef.col = @s ghef.vel.z
scoreboard players operation $r ghef.col = @s ghef.radius

# Localize to the map
scoreboard players operation $cx ghef.col -= $map.x ghef.game
scoreboard players operation $cy ghef.col -= $map.y ghef.game
scoreboard players operation $cz ghef.col -= $map.z ghef.game