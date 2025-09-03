
function ghef:physics/collision/shape/convex_quad/helper/delta/pull/1

# alpha = dot(-V, delta[i])
scoreboard players operation $alpha ghef.col = $vx ghef.col
scoreboard players operation #alpha.t0 ghef.col = $vy ghef.col
scoreboard players operation #alpha.t1 ghef.col = $vz ghef.col
scoreboard players operation $alpha ghef.col *= $d1x ghef.col
scoreboard players operation #alpha.t0 ghef.col *= $d1y ghef.col
scoreboard players operation #alpha.t1 ghef.col *= $d1z ghef.col
scoreboard players operation $alpha ghef.col += #alpha.t0 ghef.col
scoreboard players operation $alpha ghef.col += #alpha.t1 ghef.col
scoreboard players operation $alpha ghef.col /= $-base ghef.col

# if alpha < 0 then we can ignore the rest
execute if score $alpha ghef.col matches ..-1 run return fail

# dsq = dot(delta[i], delta[i]) - radius * radius
scoreboard players operation $dsq ghef.col = $d1x ghef.col
scoreboard players operation #dsq.t0 ghef.col = $d1y ghef.col
scoreboard players operation #dsq.t1 ghef.col = $d1z ghef.col
scoreboard players operation $dsq ghef.col *= $d1x ghef.col
scoreboard players operation #dsq.t0 ghef.col *= $d1y ghef.col
scoreboard players operation #dsq.t1 ghef.col *= $d1z ghef.col
scoreboard players operation $dsq ghef.col += #dsq.t0 ghef.col
scoreboard players operation $dsq ghef.col += #dsq.t1 ghef.col
scoreboard players operation $dsq ghef.col /= $base ghef.col
scoreboard players operation #dsq.t0 ghef.col = $r ghef.col
scoreboard players operation #dsq.t0 ghef.col *= $r ghef.col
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

# if beta < 0 then we can ignore the rest
execute if score $beta ghef.col matches ..-1 run return fail

# tbar = (alpha - sqrt(beta)) / vsq
scoreboard players operation $tbar ghef.col = $alpha ghef.col
scoreboard players operation $sqrt.in ghef.col = $beta ghef.col
function ghef:physics/collision/helper/sqrt
scoreboard players operation $tbar ghef.col -= $sqrt.out ghef.col
scoreboard players operation $tbar ghef.col *= $base ghef.col
scoreboard players operation $tbar ghef.col /= $vsq ghef.col

execute if score $tbar ghef.col > $tick_time ghef.col run return fail

function ghef:physics/collision/shape/convex_quad/helper/nu/pull/0
function ghef:physics/collision/shape/convex_quad/helper/delp/pull/0

# Test final variables
scoreboard players operation #nu ghef.col = $nu0 ghef.col
scoreboard players operation #nu ghef.col *= $tbar ghef.col
scoreboard players operation #nu ghef.col /= $base ghef.col
scoreboard players operation $delp0 ghef.col += #nu ghef.col
execute if score $delp0 ghef.col matches ..-1 run return fail

function ghef:physics/collision/shape/convex_quad/helper/nu/pull/1
function ghef:physics/collision/shape/convex_quad/helper/del/pull/1

scoreboard players operation #nu ghef.col = $nu1 ghef.col
scoreboard players operation #nu ghef.col *= $tbar ghef.col
scoreboard players operation #nu ghef.col /= $base ghef.col
scoreboard players operation $del1 ghef.col += #nu ghef.col
execute if score $del1 ghef.col matches 1.. run return fail

# If all tests pass, then we definitely hit the corner
# and so, attempt to update the earliest collision time

scoreboard players operation #phx ghef.col = $vx ghef.col
scoreboard players operation #phy ghef.col = $vy ghef.col
scoreboard players operation #phz ghef.col = $vz ghef.col
scoreboard players operation #phx ghef.col *= $tbar ghef.col
scoreboard players operation #phy ghef.col *= $tbar ghef.col
scoreboard players operation #phz ghef.col *= $tbar ghef.col
scoreboard players operation #phx ghef.col /= $base ghef.col
scoreboard players operation #phy ghef.col /= $base ghef.col
scoreboard players operation #phz ghef.col /= $base ghef.col
scoreboard players operation #phx ghef.col += $d1x ghef.col
scoreboard players operation #phy ghef.col += $d1y ghef.col
scoreboard players operation #phz ghef.col += $d1z ghef.col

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

data modify storage ghef:collision collision set value {normal: [0f,0f,0f], time: 2147483647}

execute store result storage ghef:collision collision.time int 1 run scoreboard players get $tbar ghef.col
execute store result storage ghef:collision collision.normal[0] float 0.001 run scoreboard players get #phx ghef.col
execute store result storage ghef:collision collision.normal[1] float 0.001 run scoreboard players get #phy ghef.col
execute store result storage ghef:collision collision.normal[2] float 0.001 run scoreboard players get #phz ghef.col

data modify storage ghef:collision this_collisions append from storage ghef:collision collision

return 1