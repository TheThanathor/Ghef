
## TODO: Transfer this logic to be testing gravity along the normal of the hit instead of assuming a flat surface
scoreboard players operation $dvy ghef.col = $hitny ghef.col
scoreboard players operation $dvy ghef.col *= $gravity ghef.col
scoreboard players operation $dvy ghef.col /= $base ghef.col

execute if score @s ghef.vel.y <= $dvy ghef.col run scoreboard players set @s ghef.vel.y 0

tellraw @a ["AAAAAAAAAAAAAAAAA", {"score":{"name":"$dvy","objective":"ghef.col"}}]

# Check to see if this ghef should be stopped
# Calculate |v|^2
scoreboard players operation #vsq ghef.col = @s ghef.vel.x
scoreboard players operation #vsq.t0 ghef.col = @s ghef.vel.y
scoreboard players operation #vsq.t1 ghef.col = @s ghef.vel.z
scoreboard players operation #vsq ghef.col *= @s ghef.vel.x
scoreboard players operation #vsq.t0 ghef.col *= @s ghef.vel.y
scoreboard players operation #vsq.t1 ghef.col *= @s ghef.vel.z
scoreboard players operation #vsq ghef.col += #vsq.t0 ghef.col
scoreboard players operation #vsq ghef.col += #vsq.t1 ghef.col
scoreboard players operation #vsq ghef.col /= $base ghef.col

# We assume if |v|^2 < velocity_threshold, we stop
execute if score #vsq ghef.col <= $v_threshold ghef.col run function ghef:physics/collision/resolve/update/stop_ghef
