
scoreboard players operation $nu2 ghef.col = $e2x ghef.col
scoreboard players operation #nu2.t0 ghef.col = $e2y ghef.col
scoreboard players operation #nu2.t1 ghef.col = $e2z ghef.col
scoreboard players operation $nu2 ghef.col *= $vx ghef.col
scoreboard players operation #nu2.t0 ghef.col *= $vy ghef.col
scoreboard players operation #nu2.t1 ghef.col *= $vz ghef.col
scoreboard players operation $nu2 ghef.col += #nu2.t0 ghef.col
scoreboard players operation $nu2 ghef.col += #nu2.t1 ghef.col
scoreboard players operation $nu2 ghef.col /= $base ghef.col

scoreboard players operation @s ghef.col.nu2 = $nu2 ghef.col