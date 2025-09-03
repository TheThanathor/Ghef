
# Ran as a ghef, the variables vx, vy, vz, r, cx, cy, cz should be set for the ghef that we're testing for collision with

# Normalize the collision to the origin
scoreboard players operation $dx ghef.col = $cx ghef.col
scoreboard players operation $dy ghef.col = $cy ghef.col
scoreboard players operation $dz ghef.col = $cz ghef.col
scoreboard players operation $dx ghef.col -= @s ghef.pos.x
scoreboard players operation $dy ghef.col -= @s ghef.pos.y
scoreboard players operation $dz ghef.col -= @s ghef.pos.z
scoreboard players operation $dx ghef.col += $map.x ghef.game
scoreboard players operation $dy ghef.col += $map.y ghef.game
scoreboard players operation $dz ghef.col += $map.z ghef.game

scoreboard players operation $ux ghef.col = $vx ghef.col
scoreboard players operation $uy ghef.col = $vy ghef.col
scoreboard players operation $uz ghef.col = $vz ghef.col
scoreboard players operation $ux ghef.col -= @s ghef.vel.x
scoreboard players operation $uy ghef.col -= @s ghef.vel.y
scoreboard players operation $uz ghef.col -= @s ghef.vel.z

scoreboard players operation $R ghef.col = $r ghef.col
scoreboard players operation $R ghef.col += @s ghef.radius

# Calculate the speed squared
scoreboard players operation $vsq ghef.col = $ux ghef.col
scoreboard players operation #vsq.t0 ghef.col = $uy ghef.col
scoreboard players operation #vsq.t1 ghef.col = $uz ghef.col
scoreboard players operation $vsq ghef.col *= $ux ghef.col
scoreboard players operation #vsq.t0 ghef.col *= $uy ghef.col
scoreboard players operation #vsq.t1 ghef.col *= $uz ghef.col
scoreboard players operation $vsq ghef.col += #vsq.t0 ghef.col
scoreboard players operation $vsq ghef.col += #vsq.t1 ghef.col
scoreboard players operation $vsq ghef.col /= $base ghef.col

# Calculate alpha = dot(-v, c)
scoreboard players operation $alpha ghef.col = $ux ghef.col
scoreboard players operation #alpha.t0 ghef.col = $uy ghef.col
scoreboard players operation #alpha.t1 ghef.col = $uz ghef.col
scoreboard players operation $alpha ghef.col *= $dx ghef.col
scoreboard players operation #alpha.t0 ghef.col *= $dy ghef.col
scoreboard players operation #alpha.t1 ghef.col *= $dz ghef.col
scoreboard players operation $alpha ghef.col += #alpha.t0 ghef.col
scoreboard players operation $alpha ghef.col += #alpha.t1 ghef.col
scoreboard players operation $alpha ghef.col /= $-base ghef.col

tellraw @a ["alpha ", {"score": {"name": "$alpha","objective": "ghef.col"}}]

# if alpha < 0 then we can ignore the rest
execute if score $alpha ghef.col matches ..-1 run return fail

# dsq = dot(c, c) - radius * radius
scoreboard players operation $dsq ghef.col = $dx ghef.col
scoreboard players operation #dsq.t0 ghef.col = $dy ghef.col
scoreboard players operation #dsq.t1 ghef.col = $dz ghef.col
scoreboard players operation $dsq ghef.col *= $dx ghef.col
scoreboard players operation #dsq.t0 ghef.col *= $dy ghef.col
scoreboard players operation #dsq.t1 ghef.col *= $dz ghef.col
scoreboard players operation $dsq ghef.col += #dsq.t0 ghef.col
scoreboard players operation $dsq ghef.col += #dsq.t1 ghef.col
scoreboard players operation $dsq ghef.col /= $base ghef.col
scoreboard players operation #dsq.t0 ghef.col = $R ghef.col
scoreboard players operation #dsq.t0 ghef.col *= $R ghef.col
scoreboard players operation #dsq.t0 ghef.col /= $base ghef.col
scoreboard players operation $dsq ghef.col -= #dsq.t0 ghef.col

# beta = alpha * alpha - vsq * dsq
scoreboard players operation $beta ghef.col = $alpha ghef.col
scoreboard players operation $beta ghef.col *= $alpha ghef.col
scoreboard players operation $beta ghef.col /= $base ghef.col
scoreboard players operation #beta.t0 ghef.col = $vsq ghef.col
scoreboard players operation #beta.t0 ghef.col *= $dsq ghef.col
scoreboard players operation #beta.t0 ghef.col /= $base ghef.col
scoreboard players operation $beta ghef.col -= #beta.t0 ghef.col

tellraw @a ["beta ", {"score": {"name": "$beta","objective": "ghef.col"}}]

# if beta < 0 then we can ignore the rest
execute if score $beta ghef.col matches ..-1 run return fail

# if we're here, then we have a collision, but we'll need to calculate when.

# tbar = (alpha - sqrt(beta)) / vsq
scoreboard players operation $tbar ghef.col = $alpha ghef.col
scoreboard players operation $sqrt.in ghef.col = $beta ghef.col
function ghef:physics/collision/helper/sqrt
scoreboard players operation $tbar ghef.col -= $sqrt.out ghef.col
scoreboard players operation $tbar ghef.col *= $base ghef.col
scoreboard players operation $tbar ghef.col /= $vsq ghef.col

tellraw @a ["tbar ", {"score": {"name": "$tbar","objective": "ghef.col"}}]

execute if score $tbar ghef.col > $tick_time ghef.col run return fail
execute if score $tbar ghef.col matches ..-5 run return fail

# If we're here, then we must have a valid collision and we now need to calculate the hit normal

scoreboard players operation #phx ghef.col = $ux ghef.col
scoreboard players operation #phy ghef.col = $uy ghef.col
scoreboard players operation #phz ghef.col = $uz ghef.col
scoreboard players operation #phx ghef.col *= $tbar ghef.col
scoreboard players operation #phy ghef.col *= $tbar ghef.col
scoreboard players operation #phz ghef.col *= $tbar ghef.col
scoreboard players operation #phx ghef.col /= $base ghef.col
scoreboard players operation #phy ghef.col /= $base ghef.col
scoreboard players operation #phz ghef.col /= $base ghef.col
scoreboard players operation #phx ghef.col += $dx ghef.col
scoreboard players operation #phy ghef.col += $dy ghef.col
scoreboard players operation #phz ghef.col += $dz ghef.col

execute store result storage ghef:collision mag.x float 0.001 run scoreboard players get #phx ghef.col
execute store result storage ghef:collision mag.y float 0.001 run scoreboard players get #phy ghef.col
execute store result storage ghef:collision mag.z float 0.001 run scoreboard players get #phz ghef.col

function ghef:physics/collision/helper/magnitude with storage ghef:collision mag

scoreboard players operation #phx ghef.col *= $base ghef.col
scoreboard players operation #phy ghef.col *= $base ghef.col
scoreboard players operation #phz ghef.col *= $base ghef.col
scoreboard players operation #phx ghef.col /= $magnitude ghef.col
scoreboard players operation #phy ghef.col /= $magnitude ghef.col
scoreboard players operation #phz ghef.col /= $magnitude ghef.col

data modify storage ghef:collision collision set value {normal: [0f,0f,0f], time: 2147483647, ghef_id: -1}

execute store result storage ghef:collision collision.time int 1 run scoreboard players get $tbar ghef.col
execute store result storage ghef:collision collision.ghef_id int 1 run scoreboard players get @s ghef.col.id
execute store result storage ghef:collision collision.normal[0] float 0.001 run scoreboard players get #phx ghef.col
execute store result storage ghef:collision collision.normal[1] float 0.001 run scoreboard players get #phy ghef.col
execute store result storage ghef:collision collision.normal[2] float 0.001 run scoreboard players get #phz ghef.col

data modify storage ghef:collision this_collisions append from storage ghef:collision collision

return 1

gamerule commandModificationBlockLimit 3