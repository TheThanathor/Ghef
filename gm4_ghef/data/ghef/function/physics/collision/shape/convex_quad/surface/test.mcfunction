
# Grab some preliminary needed data
scoreboard players operation $ux ghef.col = @s ghef.col.u.x
scoreboard players operation $uy ghef.col = @s ghef.col.u.y
scoreboard players operation $uz ghef.col = @s ghef.col.u.z

# Do preliminary dot-product check to see if there can be an intersection
scoreboard players operation $dud0 ghef.col = $cx ghef.col
scoreboard players operation #dud0.t0 ghef.col = $cy ghef.col
scoreboard players operation #dud0.t1 ghef.col = $cz ghef.col

scoreboard players operation $dud0 ghef.col -= @s ghef.col.p0.x
scoreboard players operation #dud0.t0 ghef.col -= @s ghef.col.p0.y
scoreboard players operation #dud0.t1 ghef.col -= @s ghef.col.p0.z

# Store this delta in case we need it later
scoreboard players operation @s ghef.col.d0.x = $dud0 ghef.col
scoreboard players operation @s ghef.col.d0.y = #dud0.t0 ghef.col
scoreboard players operation @s ghef.col.d0.z = #dud0.t1 ghef.col

scoreboard players operation $dud0 ghef.col *= $ux ghef.col
scoreboard players operation #dud0.t0 ghef.col *= $uy ghef.col
scoreboard players operation #dud0.t1 ghef.col *= $uz ghef.col

scoreboard players operation $dud0 ghef.col += #dud0.t0 ghef.col
scoreboard players operation $dud0 ghef.col += #dud0.t1 ghef.col
scoreboard players operation $dud0 ghef.col /= $base ghef.col

# Check to see whether the ball even exists on the correct side of the polygon
execute if score $dud0 ghef.col < $r ghef.col run return fail

scoreboard players operation $duv ghef.col = $ux ghef.col
scoreboard players operation #duv.t0 ghef.col = $uy ghef.col
scoreboard players operation #duv.t1 ghef.col = $uz ghef.col

scoreboard players operation $duv ghef.col *= $vx ghef.col
scoreboard players operation #duv.t0 ghef.col *= $vy ghef.col
scoreboard players operation #duv.t1 ghef.col *= $vz ghef.col

scoreboard players operation $duv ghef.col += #duv.t0 ghef.col
scoreboard players operation $duv ghef.col += #duv.t1 ghef.col
scoreboard players operation $duv ghef.col /= $base ghef.col

# Check to see whether the ball is moving towards the polygon surface that can be hit
execute if score $duv ghef.col matches 0.. run return fail

# Compute estimated hit point t-bar
# tbar = (radius - dot(U, delta[0])) / dot(U, v)
scoreboard players operation $tbar ghef.col = $r ghef.col
scoreboard players operation $tbar ghef.col -= $dud0 ghef.col
scoreboard players operation $tbar ghef.col *= $base ghef.col
scoreboard players operation $tbar ghef.col /= $duv ghef.col

execute if score $tbar ghef.col > $tick_time ghef.col run return fail

# Check that each half plane is not intersected by the ray.
# This would imply the ray does not hit within the bounds of the quad.

# tbv = tbar * V
scoreboard players operation $tbvx ghef.col = $tbar ghef.col
scoreboard players operation $tbvy ghef.col = $tbar ghef.col
scoreboard players operation $tbvz ghef.col = $tbar ghef.col

scoreboard players operation $tbvx ghef.col *= $vx ghef.col
scoreboard players operation $tbvy ghef.col *= $vy ghef.col
scoreboard players operation $tbvz ghef.col *= $vz ghef.col

scoreboard players operation $tbvx ghef.col /= $base ghef.col
scoreboard players operation $tbvy ghef.col /= $base ghef.col
scoreboard players operation $tbvz ghef.col /= $base ghef.col

## Potential Optimization:
# Create a temporary variable of c + tbv and start calculating the deltas with that instead

# Compute the dot product t-values

### CHECK 0
scoreboard players operation $d0x ghef.col = @s ghef.col.d0.x
scoreboard players operation $d0y ghef.col = @s ghef.col.d0.y
scoreboard players operation $d0z ghef.col = @s ghef.col.d0.z
scoreboard players operation $d0x ghef.col += $tbvx ghef.col
scoreboard players operation $d0y ghef.col += $tbvy ghef.col
scoreboard players operation $d0z ghef.col += $tbvz ghef.col

scoreboard players operation $d0x ghef.col *= @s ghef.col.en0.x
scoreboard players operation $d0y ghef.col *= @s ghef.col.en0.y
scoreboard players operation $d0z ghef.col *= @s ghef.col.en0.z
scoreboard players operation $d0x ghef.col += $d0y ghef.col
scoreboard players operation $d0x ghef.col += $d0z ghef.col
scoreboard players operation $d0x ghef.col /= $base ghef.col

execute if score $d0x ghef.col matches 1.. run return fail

### CHECK 1
function ghef:physics/collision/shape/convex_quad/helper/delta/calculate/1

scoreboard players operation $d1x ghef.col += $tbvx ghef.col
scoreboard players operation $d1y ghef.col += $tbvy ghef.col
scoreboard players operation $d1z ghef.col += $tbvz ghef.col

scoreboard players operation $d1x ghef.col *= @s ghef.col.en1.x
scoreboard players operation $d1y ghef.col *= @s ghef.col.en1.y
scoreboard players operation $d1z ghef.col *= @s ghef.col.en1.z
scoreboard players operation $d1x ghef.col += $d1y ghef.col
scoreboard players operation $d1x ghef.col += $d1z ghef.col
scoreboard players operation $d1x ghef.col /= $base ghef.col

execute if score $d1x ghef.col matches 1.. run return fail

### CHECK 2
function ghef:physics/collision/shape/convex_quad/helper/delta/calculate/2

scoreboard players operation $d2x ghef.col += $tbvx ghef.col
scoreboard players operation $d2y ghef.col += $tbvy ghef.col
scoreboard players operation $d2z ghef.col += $tbvz ghef.col

scoreboard players operation $d2x ghef.col *= @s ghef.col.en2.x
scoreboard players operation $d2y ghef.col *= @s ghef.col.en2.y
scoreboard players operation $d2z ghef.col *= @s ghef.col.en2.z
scoreboard players operation $d2x ghef.col += $d2y ghef.col
scoreboard players operation $d2x ghef.col += $d2z ghef.col
scoreboard players operation $d2x ghef.col /= $base ghef.col

execute if score $d2x ghef.col matches 1.. run return fail

### CHECK 3
function ghef:physics/collision/shape/convex_quad/helper/delta/calculate/3

scoreboard players operation $d3x ghef.col += $tbvx ghef.col
scoreboard players operation $d3y ghef.col += $tbvy ghef.col
scoreboard players operation $d3z ghef.col += $tbvz ghef.col

scoreboard players operation $d3x ghef.col *= @s ghef.col.en3.x
scoreboard players operation $d3y ghef.col *= @s ghef.col.en3.y
scoreboard players operation $d3z ghef.col *= @s ghef.col.en3.z
scoreboard players operation $d3x ghef.col += $d3y ghef.col
scoreboard players operation $d3x ghef.col += $d3z ghef.col
scoreboard players operation $d3x ghef.col /= $base ghef.col

execute if score $d3x ghef.col matches 1.. run return fail

# If all tests pass, then we definitely hit the polygon.
# $tbar is now the collision time, so we need to store the hit normal and hit time.

data modify storage ghef:collision collision set value {normal: [0f,0f,0f], time: 2147483647}

execute store result storage ghef:collision collision.time int 1 run scoreboard players get $tbar ghef.col
execute store result storage ghef:collision collision.normal[0] float 0.001 run scoreboard players get $ux ghef.col
execute store result storage ghef:collision collision.normal[1] float 0.001 run scoreboard players get $uy ghef.col
execute store result storage ghef:collision collision.normal[2] float 0.001 run scoreboard players get $uz ghef.col

data modify storage ghef:collision this_collisions append from storage ghef:collision collision

return 1