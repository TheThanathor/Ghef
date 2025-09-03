
scoreboard players operation $nu1 ghef.col = $e1x ghef.col
scoreboard players operation #nu1.t0 ghef.col = $e1y ghef.col
scoreboard players operation #nu1.t1 ghef.col = $e1z ghef.col
scoreboard players operation $nu1 ghef.col *= $vx ghef.col
scoreboard players operation #nu1.t0 ghef.col *= $vy ghef.col
scoreboard players operation #nu1.t1 ghef.col *= $vz ghef.col
scoreboard players operation $nu1 ghef.col += #nu1.t0 ghef.col
scoreboard players operation $nu1 ghef.col += #nu1.t1 ghef.col
scoreboard players operation $nu1 ghef.col /= $base ghef.col

scoreboard players operation @s ghef.col.nu1 = $nu1 ghef.col