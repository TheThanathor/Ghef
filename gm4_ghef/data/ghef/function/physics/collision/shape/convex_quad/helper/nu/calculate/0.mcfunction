
scoreboard players operation $nu0 ghef.col = $e0x ghef.col
scoreboard players operation #nu0.t0 ghef.col = $e0y ghef.col
scoreboard players operation #nu0.t1 ghef.col = $e0z ghef.col
scoreboard players operation $nu0 ghef.col *= $vx ghef.col
scoreboard players operation #nu0.t0 ghef.col *= $vy ghef.col
scoreboard players operation #nu0.t1 ghef.col *= $vz ghef.col
scoreboard players operation $nu0 ghef.col += #nu0.t0 ghef.col
scoreboard players operation $nu0 ghef.col += #nu0.t1 ghef.col
scoreboard players operation $nu0 ghef.col /= $base ghef.col

scoreboard players operation @s ghef.col.nu0 = $nu0 ghef.col