
# Input: $sqrt.in ghef.col
# Output: $sqrt.out ghef.col

scoreboard players set #sqrt.id ghef.col 8
scoreboard players operation $sqrt.out ghef.col = $sqrt.in ghef.col
scoreboard players operation #sqrt.S ghef.col = $sqrt.in ghef.col
function ghef:physics/collision/helper/sqrt_loop