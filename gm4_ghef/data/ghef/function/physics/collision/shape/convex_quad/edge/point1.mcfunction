
### FIRST CYCLE CHECK ##########################################

# Grab some needed data
scoreboard players operation $e1x ghef.col = @s ghef.col.e1.x
scoreboard players operation $e1y ghef.col = @s ghef.col.e1.y
scoreboard players operation $e1z ghef.col = @s ghef.col.e1.z
scoreboard players operation $esq1 ghef.col = @s ghef.col.esq1

# Calculate helper nu
function ghef:physics/collision/shape/convex_quad/helper/nu/calculate/1

# hatV = V - (edge[i] * (nu[i] / edge_squared[i]))
scoreboard players operation $hatvx ghef.col = $vx ghef.col
scoreboard players operation $hatvy ghef.col = $vy ghef.col
scoreboard players operation $hatvz ghef.col = $vz ghef.col

scoreboard players operation #hvx ghef.col = $e1x ghef.col
scoreboard players operation #hvy ghef.col = $e1y ghef.col
scoreboard players operation #hvz ghef.col = $e1z ghef.col
scoreboard players operation #hvx ghef.col *= $nu1 ghef.col
scoreboard players operation #hvy ghef.col *= $nu1 ghef.col
scoreboard players operation #hvz ghef.col *= $nu1 ghef.col
scoreboard players operation #hvx ghef.col /= $esq1 ghef.col
scoreboard players operation #hvy ghef.col /= $esq1 ghef.col
scoreboard players operation #hvz ghef.col /= $esq1 ghef.col

scoreboard players operation $hatvx ghef.col -= #hvx ghef.col
scoreboard players operation $hatvy ghef.col -= #hvy ghef.col
scoreboard players operation $hatvz ghef.col -= #hvz ghef.col

# hvsq = dot(hatV, hatV)
scoreboard players operation $hvsq ghef.col = $hatvx ghef.col
scoreboard players operation #hvsq.t0 ghef.col = $hatvy ghef.col
scoreboard players operation #hvsq.t1 ghef.col = $hatvz ghef.col
scoreboard players operation $hvsq ghef.col *= $hatvx ghef.col
scoreboard players operation #hvsq.t0 ghef.col *= $hatvy ghef.col
scoreboard players operation #hvsq.t1 ghef.col *= $hatvz ghef.col
scoreboard players operation $hvsq ghef.col += #hvsq.t0 ghef.col
scoreboard players operation $hvsq ghef.col += #hvsq.t1 ghef.col
scoreboard players operation $hvsq ghef.col /= $base ghef.col

# if hvsq <= 0 then we can ignore the rest
execute if score $hsvq ghef.col matches ..0 run return fail

### SECOND CYCLE CHECK #########################################

# Calculate helpers
function ghef:physics/collision/shape/convex_quad/helper/del/calculate/1

# hatDelta = (edge[i] * (del[i] / edge_squared[i])) - delta[i]
scoreboard players operation #hdx ghef.col = $e1x ghef.col
scoreboard players operation #hdy ghef.col = $e1y ghef.col
scoreboard players operation #hdz ghef.col = $e1z ghef.col
scoreboard players operation #hdx ghef.col *= $del1 ghef.col
scoreboard players operation #hdy ghef.col *= $del1 ghef.col
scoreboard players operation #hdz ghef.col *= $del1 ghef.col
scoreboard players operation #hdx ghef.col /= $esq1 ghef.col
scoreboard players operation #hdy ghef.col /= $esq1 ghef.col
scoreboard players operation #hdz ghef.col /= $esq1 ghef.col

scoreboard players operation $hatdx ghef.col = #hdx ghef.col
scoreboard players operation $hatdy ghef.col = #hdy ghef.col
scoreboard players operation $hatdz ghef.col = #hdz ghef.col
scoreboard players operation $hatdx ghef.col -= $d1x ghef.col
scoreboard players operation $hatdy ghef.col -= $d1y ghef.col
scoreboard players operation $hatdz ghef.col -= $d1z ghef.col

# alpha = dot(hatV, hatDelta)
scoreboard players operation $alpha ghef.col = $hatvx ghef.col
scoreboard players operation #alpha.t0 ghef.col = $hatvy ghef.col
scoreboard players operation #alpha.t1 ghef.col = $hatvz ghef.col
scoreboard players operation $alpha ghef.col *= $hatdx ghef.col
scoreboard players operation #alpha.t0 ghef.col *= $hatdy ghef.col
scoreboard players operation #alpha.t1 ghef.col *= $hatdz ghef.col
scoreboard players operation $alpha ghef.col += #alpha.t0 ghef.col
scoreboard players operation $alpha ghef.col += #alpha.t1 ghef.col
scoreboard players operation $alpha ghef.col /= $base ghef.col

# if alpha < 0 then we can ignore the rest
execute if score $alpha ghef.col matches ..-1 run return fail

### THIRD CYCLE CHECK ##########################################

# hdsq = dot(hatDelta, hatDelta) - radius*radius
scoreboard players operation $hdsq ghef.col = $hatdx ghef.col
scoreboard players operation #hdsq.t0 ghef.col = $hatdy ghef.col
scoreboard players operation #hdsq.t1 ghef.col = $hatdz ghef.col
scoreboard players operation $hdsq ghef.col *= $hatdx ghef.col
scoreboard players operation #hdsq.t0 ghef.col *= $hatdy ghef.col
scoreboard players operation #hdsq.t1 ghef.col *= $hatdz ghef.col
scoreboard players operation $hdsq ghef.col += #hdsq.t0 ghef.col
scoreboard players operation $hdsq ghef.col += #hdsq.t1 ghef.col
scoreboard players operation #hdsq.t0 ghef.col = $r ghef.col
scoreboard players operation #hdsq.t0 ghef.col *= $r ghef.col
scoreboard players operation $hdsq ghef.col -= #hdsq.t0 ghef.col
scoreboard players operation $hdsq ghef.col /= $base ghef.col

# beta = alpha * alpha - hvsq * hdsq
scoreboard players operation $beta ghef.col = $alpha ghef.col
scoreboard players operation $beta ghef.col *= $alpha ghef.col
scoreboard players operation $beta ghef.col /= $base ghef.col
scoreboard players operation #beta.t0 ghef.col = $hvsq ghef.col
scoreboard players operation #beta.t0 ghef.col *= $hdsq ghef.col
scoreboard players operation #beta.t0 ghef.col /= $base ghef.col
scoreboard players operation $beta ghef.col -= #beta.t0 ghef.col

# if beta < 0 then we can ignore the rest
execute if score $beta ghef.col matches ..-1 run return fail

### FOURTH CYCLE CHECK #########################################

# tbar = (alpha - sqrt(beta)) / hvsq
scoreboard players operation $tbar ghef.col = $alpha ghef.col
scoreboard players operation $sqrt.in ghef.col = $beta ghef.col
function ghef:physics/collision/helper/sqrt
scoreboard players operation $tbar ghef.col -= $sqrt.out ghef.col
scoreboard players operation $tbar ghef.col *= $base ghef.col
scoreboard players operation $tbar ghef.col /= $hvsq ghef.col

execute if score $tbar ghef.col > $tick_time ghef.col run return fail

# mu = dot(edge_normals[i], delta[i])
scoreboard players operation $mu ghef.col = @s ghef.col.en1.x
scoreboard players operation #mu.t0 ghef.col = @s ghef.col.en1.y
scoreboard players operation #mu.t1 ghef.col = @s ghef.col.en1.z
scoreboard players operation $mu ghef.col *= $d1x ghef.col
scoreboard players operation #mu.t0 ghef.col *= $d1y ghef.col
scoreboard players operation #mu.t1 ghef.col *= $d1z ghef.col
scoreboard players operation $mu ghef.col += #mu.t0 ghef.col
scoreboard players operation $mu ghef.col += #mu.t1 ghef.col
scoreboard players operation $mu ghef.col /= $base ghef.col

# omega = dot(edge_normals[i], hatV) * tbar
scoreboard players operation $omega ghef.col = @s ghef.col.en1.x
scoreboard players operation #omega.t0 ghef.col = @s ghef.col.en1.y
scoreboard players operation #omega.t1 ghef.col = @s ghef.col.en1.z
scoreboard players operation $omega ghef.col *= $hatvx ghef.col
scoreboard players operation #omega.t0 ghef.col *= $hatvy ghef.col
scoreboard players operation #omega.t1 ghef.col *= $hatvz ghef.col
scoreboard players operation $omega ghef.col += #omega.t0 ghef.col
scoreboard players operation $omega ghef.col += #omega.t1 ghef.col
scoreboard players operation $omega ghef.col /= $base ghef.col
scoreboard players operation $omega ghef.col *= $tbar ghef.col
scoreboard players operation $omega ghef.col /= $base ghef.col

# Final variable tests
scoreboard players operation $mu ghef.col += $omega ghef.col
execute if score $mu ghef.col matches ..-1 run return fail

scoreboard players operation $nu1 ghef.col *= $tbar ghef.col
scoreboard players operation $nu1 ghef.col /= $base ghef.col
scoreboard players operation $del1 ghef.col += $nu1 ghef.col
execute if score $del1 ghef.col matches ..-1 run return fail

function ghef:physics/collision/shape/convex_quad/helper/delp/calculate/1

scoreboard players operation $delp1 ghef.col += $nu1 ghef.col
execute if score $delp1 ghef.col matches 1.. run return fail

# If all tests pass, then we definitely hit the edge.
# $tbar is now the collision time, so we need to store the hit normal and hit time.
# We need to first calculate the hit normal

scoreboard players operation #hitx ghef.col = $vx ghef.col
scoreboard players operation #hity ghef.col = $vy ghef.col
scoreboard players operation #hitz ghef.col = $vz ghef.col
scoreboard players operation #hitx ghef.col *= $tbar ghef.col
scoreboard players operation #hity ghef.col *= $tbar ghef.col
scoreboard players operation #hitz ghef.col *= $tbar ghef.col
scoreboard players operation #hitx ghef.col /= $base ghef.col
scoreboard players operation #hity ghef.col /= $base ghef.col
scoreboard players operation #hitz ghef.col /= $base ghef.col
scoreboard players operation #hitx ghef.col += $cx ghef.col
scoreboard players operation #hity ghef.col += $cy ghef.col
scoreboard players operation #hitz ghef.col += $cz ghef.col
scoreboard players operation #phx ghef.col = #hitx ghef.col
scoreboard players operation #phy ghef.col = #hity ghef.col
scoreboard players operation #phz ghef.col = #hitz ghef.col
scoreboard players operation #hitx ghef.col -= @s ghef.col.p1.x
scoreboard players operation #hity ghef.col -= @s ghef.col.p1.y
scoreboard players operation #hitz ghef.col -= @s ghef.col.p1.z
scoreboard players operation #hitx ghef.col *= $e1x ghef.col
scoreboard players operation #hity ghef.col *= $e1y ghef.col
scoreboard players operation #hitz ghef.col *= $e1z ghef.col
scoreboard players operation #hitx ghef.col += #hity ghef.col
scoreboard players operation #hitx ghef.col += #hitz ghef.col
scoreboard players operation #hitx ghef.col /= $esq1 ghef.col
scoreboard players operation $e1x ghef.col *= #hitx ghef.col
scoreboard players operation $e1y ghef.col *= #hitx ghef.col
scoreboard players operation $e1z ghef.col *= #hitx ghef.col
scoreboard players operation $e1x ghef.col /= $base ghef.col
scoreboard players operation $e1y ghef.col /= $base ghef.col
scoreboard players operation $e1z ghef.col /= $base ghef.col
scoreboard players operation $e1x ghef.col += @s ghef.col.p1.x
scoreboard players operation $e1y ghef.col += @s ghef.col.p1.y
scoreboard players operation $e1z ghef.col += @s ghef.col.p1.z
scoreboard players operation #phx ghef.col -= $e1x ghef.col
scoreboard players operation #phy ghef.col -= $e1y ghef.col
scoreboard players operation #phz ghef.col -= $e1z ghef.col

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