
scoreboard players operation $nu3 ghef.col = $e3x ghef.col
scoreboard players operation #nu3.t0 ghef.col = $e3y ghef.col
scoreboard players operation #nu3.t1 ghef.col = $e3z ghef.col
scoreboard players operation $nu3 ghef.col *= $vx ghef.col
scoreboard players operation #nu3.t0 ghef.col *= $vy ghef.col
scoreboard players operation #nu3.t1 ghef.col *= $vz ghef.col
scoreboard players operation $nu3 ghef.col += #nu3.t0 ghef.col
scoreboard players operation $nu3 ghef.col += #nu3.t1 ghef.col
scoreboard players operation $nu3 ghef.col /= $base ghef.col

scoreboard players operation @s ghef.col.nu3 = $nu3 ghef.col