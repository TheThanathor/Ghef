
# If we're in here, there should be only one ghef with the colide tag.
function ghef:physics/collision/helper/set_collision_vars

# tellraw @a ["n", {"score": {"name": "$hitnx","objective": "ghef.col"}},", ",{"score": {"name": "$hitny","objective": "ghef.col"}},", ", {"score": {"name": "$hitnz","objective": "ghef.col"}}]
# tellraw @a ["v1", {"score": {"name": "$vx","objective": "ghef.col"}},", ",{"score": {"name": "$vy","objective": "ghef.col"}},", ", {"score": {"name": "$vz","objective": "ghef.col"}}]

# Goal: Calculate u = v - 2 * dot(v, n)n
# 2 * dot(v, n)
scoreboard players operation $dvn ghef.col = $vx ghef.col
scoreboard players operation #dvn.t0 ghef.col = $vy ghef.col
scoreboard players operation #dvn.t1 ghef.col = $vz ghef.col
scoreboard players operation $dvn ghef.col *= $hitnx ghef.col
scoreboard players operation #dvn.t0 ghef.col *= $hitny ghef.col
scoreboard players operation #dvn.t1 ghef.col *= $hitnz ghef.col
scoreboard players operation $dvn ghef.col += #dvn.t0 ghef.col
scoreboard players operation $dvn ghef.col += #dvn.t1 ghef.col
scoreboard players operation $dvn ghef.col /= $half_base ghef.col

# n (2 * dot(v, n))
scoreboard players operation $nnx ghef.col = $hitnx ghef.col
scoreboard players operation $nny ghef.col = $hitny ghef.col
scoreboard players operation $nnz ghef.col = $hitnz ghef.col
scoreboard players operation $nnx ghef.col *= $dvn ghef.col
scoreboard players operation $nny ghef.col *= $dvn ghef.col
scoreboard players operation $nnz ghef.col *= $dvn ghef.col
scoreboard players operation $nnx ghef.col /= $base ghef.col
scoreboard players operation $nny ghef.col /= $base ghef.col
scoreboard players operation $nnz ghef.col /= $base ghef.col

# Adjust our velocity
scoreboard players operation @s ghef.vel.x -= $nnx ghef.col
scoreboard players operation @s ghef.vel.y -= $nny ghef.col
scoreboard players operation @s ghef.vel.z -= $nnz ghef.col

# Calculate small perturbation for the bounce
execute store result score $px ghef.col run random value 0..1
execute store result score $py ghef.col run random value -20..20
execute store result score $pz ghef.col run random value 0..1
scoreboard players operation $px ghef.col += $bouncex ghef.col
scoreboard players operation $py ghef.col += $bouncey ghef.col
scoreboard players operation $pz ghef.col += $bouncez ghef.col

# Apply friction on bounce
scoreboard players operation @s ghef.vel.x *= $px ghef.col
scoreboard players operation @s ghef.vel.y *= $py ghef.col
scoreboard players operation @s ghef.vel.z *= $pz ghef.col
scoreboard players operation @s ghef.vel.x /= $base ghef.col
scoreboard players operation @s ghef.vel.y /= $base ghef.col
scoreboard players operation @s ghef.vel.z /= $base ghef.col


## TODO: CHANGE TO MEASURE VELOCITY ALONG NORMAL (DOT PRODUCT)
scoreboard players operation $dvy ghef.col = $hitny ghef.col
scoreboard players operation $dvy ghef.col *= $gravity ghef.col
scoreboard players operation $dvy ghef.col /= $base ghef.col

execute if score @s ghef.vel.y <= $dvy ghef.col run scoreboard players set @s ghef.vel.y 0

tag @s add ghef.recompute

tellraw @a [{"text":"wall_hit ","color":"#ffa632"}, {"score": {"name": "@s","objective": "ghef.vel.x"},"color":"white"},{"text":", ","color":"white"},{"score": {"name": "@s","objective": "ghef.vel.y"},"color":"white"},{"text":", ","color":"white"},{"score": {"name": "@s","objective": "ghef.vel.z"},"color":"white"}]