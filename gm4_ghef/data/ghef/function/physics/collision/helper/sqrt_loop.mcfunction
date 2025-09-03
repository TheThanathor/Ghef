
scoreboard players remove #sqrt.id ghef.col 1

scoreboard players operation #sqrt ghef.col = #sqrt.S ghef.col
scoreboard players operation #sqrt ghef.col *= $base ghef.col
scoreboard players operation #sqrt ghef.col /= $sqrt.out ghef.col
scoreboard players operation #sqrt ghef.col += $sqrt.out ghef.col
scoreboard players operation #sqrt ghef.col /= #2 ghef.col
scoreboard players operation $sqrt.out ghef.col = #sqrt ghef.col

execute if score #sqrt.id ghef.col matches 1.. run function ghef:physics/collision/helper/sqrt_loop

