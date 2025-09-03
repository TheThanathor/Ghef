
execute as @e[type=item_display,tag=ghef.collide] if score @s ghef.col.id = $ghef_hit ghef.col run tag @s add ghef.recompute
execute as @e[type=item_display,tag=ghef.collide] if score @s ghef.col.id = $ghef_hit ghef.col run tag @s add ghef.o2
execute as @e[type=item_display,tag=ghef.collide] if score @s ghef.col.id = $best ghef.col run tag @s add ghef.recompute
execute as @e[type=item_display,tag=ghef.collide] if score @s ghef.col.id = $best ghef.col run tag @s add ghef.o1

tellraw @a ["ghef C1 ", {"score": {"name": "@e[type=item_display,tag=ghef.o1]","objective":"ghef.pos.x"}},", ", {"score": {"name": "@e[type=item_display,tag=ghef.o1]","objective":"ghef.pos.y"}},", ", {"score": {"name": "@e[type=item_display,tag=ghef.o1]","objective":"ghef.pos.z"}}]
tellraw @a ["ghef C2 ", {"score": {"name": "@e[type=item_display,tag=ghef.o2]","objective":"ghef.pos.x"}},", ", {"score": {"name": "@e[type=item_display,tag=ghef.o2]","objective":"ghef.pos.y"}},", ", {"score": {"name": "@e[type=item_display,tag=ghef.o2]","objective":"ghef.pos.z"}}]

tellraw @a ["ghef V1 ", {"score": {"name": "@e[type=item_display,tag=ghef.o1]","objective":"ghef.vel.x"}},", ", {"score": {"name": "@e[type=item_display,tag=ghef.o1]","objective":"ghef.vel.y"}},", ", {"score": {"name": "@e[type=item_display,tag=ghef.o1]","objective":"ghef.vel.z"}}]
tellraw @a ["ghef V2 ", {"score": {"name": "@e[type=item_display,tag=ghef.o2]","objective":"ghef.vel.x"}},", ", {"score": {"name": "@e[type=item_display,tag=ghef.o2]","objective":"ghef.vel.y"}},", ", {"score": {"name": "@e[type=item_display,tag=ghef.o2]","objective":"ghef.vel.z"}}]

# We consider the $best ghef to be the object 1, and the $ghef_hit ghef to be object 2
# We do not need to normalize position here since it is relative anyway.
scoreboard players operation $dx ghef.col = @e[type=item_display,tag=ghef.o2] ghef.pos.x
scoreboard players operation $dy ghef.col = @e[type=item_display,tag=ghef.o2] ghef.pos.y
scoreboard players operation $dz ghef.col = @e[type=item_display,tag=ghef.o2] ghef.pos.z
scoreboard players operation $dx ghef.col -= @e[type=item_display,tag=ghef.o1] ghef.pos.x
scoreboard players operation $dy ghef.col -= @e[type=item_display,tag=ghef.o1] ghef.pos.y
scoreboard players operation $dz ghef.col -= @e[type=item_display,tag=ghef.o1] ghef.pos.z

scoreboard players operation $ux ghef.col = @e[type=item_display,tag=ghef.o2] ghef.vel.x
scoreboard players operation $uy ghef.col = @e[type=item_display,tag=ghef.o2] ghef.vel.y
scoreboard players operation $uz ghef.col = @e[type=item_display,tag=ghef.o2] ghef.vel.z
scoreboard players operation $ux ghef.col -= @e[type=item_display,tag=ghef.o1] ghef.vel.x
scoreboard players operation $uy ghef.col -= @e[type=item_display,tag=ghef.o1] ghef.vel.y
scoreboard players operation $uz ghef.col -= @e[type=item_display,tag=ghef.o1] ghef.vel.z

scoreboard players operation $r1 ghef.col = @e[type=item_display,tag=ghef.o1] ghef.radius
scoreboard players operation $r2 ghef.col = @e[type=item_display,tag=ghef.o2] ghef.radius

# Now we need to compute the mass ratios, we will assume mass is directly proportional to radius cubed
# We first calculate the cube of the radiuses
# cbrt(2147483647) ~ 1290, so we will assume the radius limit is 1.290 blocks
scoreboard players operation $r1p3 ghef.col = $r1 ghef.col
scoreboard players operation $r1p3 ghef.col *= $r1 ghef.col
scoreboard players operation $r1p3 ghef.col *= $r1 ghef.col
scoreboard players operation $r1p3 ghef.col /= $basesq ghef.col

scoreboard players operation $r2p3 ghef.col = $r2 ghef.col
scoreboard players operation $r2p3 ghef.col *= $r2 ghef.col
scoreboard players operation $r2p3 ghef.col *= $r2 ghef.col
scoreboard players operation $r2p3 ghef.col /= $basesq ghef.col

# Calculate mass-ratio denominator
scoreboard players operation $mdenom ghef.col = $r1p3 ghef.col
scoreboard players operation $mdenom ghef.col += $r2p3 ghef.col
scoreboard players operation $mdenom ghef.col *= $base ghef.col

# (1 + e)dot(v2 - v1, n)
scoreboard players operation $dvc ghef.col = $hitnx ghef.col
scoreboard players operation #dvc.t0 ghef.col = $hitny ghef.col
scoreboard players operation #dvc.t1 ghef.col = $hitnz ghef.col
scoreboard players operation $dvc ghef.col *= $ux ghef.col
scoreboard players operation #dvc.t0 ghef.col *= $uy ghef.col
scoreboard players operation #dvc.t1 ghef.col *= $uz ghef.col
scoreboard players operation $dvc ghef.col += #dvc.t0 ghef.col
scoreboard players operation $dvc ghef.col += #dvc.t1 ghef.col
scoreboard players operation $dvc ghef.col /= $base ghef.col

# Now we calculate the strength of the normal's effect on the intersection
scoreboard players operation $vdx ghef.col = $hitnx ghef.col
scoreboard players operation $vdy ghef.col = $hitny ghef.col
scoreboard players operation $vdz ghef.col = $hitnz ghef.col
scoreboard players operation $vdx ghef.col *= $dvc ghef.col
scoreboard players operation $vdy ghef.col *= $dvc ghef.col
scoreboard players operation $vdz ghef.col *= $dvc ghef.col
scoreboard players operation $vdx ghef.col /= $base ghef.col
scoreboard players operation $vdy ghef.col /= $base ghef.col
scoreboard players operation $vdz ghef.col /= $base ghef.col

# Restitution
scoreboard players operation #rest ghef.col = $restit ghef.col
scoreboard players operation #rest ghef.col += $base ghef.col

scoreboard players operation $vd1 ghef.col = $dvc ghef.col
scoreboard players operation $vd1 ghef.col *= #rest ghef.col
scoreboard players operation $vd1 ghef.col *= $r2p3 ghef.col
scoreboard players operation $vd1 ghef.col /= $mdenom ghef.col

scoreboard players operation $vd2 ghef.col = $dvc ghef.col
scoreboard players operation $vd2 ghef.col *= #rest ghef.col
scoreboard players operation $vd2 ghef.col *= $r1p3 ghef.col
scoreboard players operation $vd2 ghef.col /= $mdenom ghef.col


# Compute the velocity adjustments
scoreboard players operation $v1dx ghef.col = $hitnx ghef.col
scoreboard players operation $v1dy ghef.col = $hitny ghef.col
scoreboard players operation $v1dz ghef.col = $hitnz ghef.col
scoreboard players operation $v1dx ghef.col *= $vd1 ghef.col
scoreboard players operation $v1dy ghef.col *= $vd1 ghef.col
scoreboard players operation $v1dz ghef.col *= $vd1 ghef.col
scoreboard players operation $v1dx ghef.col /= $base ghef.col
scoreboard players operation $v1dy ghef.col /= $base ghef.col
scoreboard players operation $v1dz ghef.col /= $base ghef.col

scoreboard players operation $v2dx ghef.col = $hitnx ghef.col
scoreboard players operation $v2dy ghef.col = $hitny ghef.col
scoreboard players operation $v2dz ghef.col = $hitnz ghef.col
scoreboard players operation $v2dx ghef.col *= $vd2 ghef.col
scoreboard players operation $v2dy ghef.col *= $vd2 ghef.col
scoreboard players operation $v2dz ghef.col *= $vd2 ghef.col
scoreboard players operation $v2dx ghef.col /= $base ghef.col
scoreboard players operation $v2dy ghef.col /= $base ghef.col
scoreboard players operation $v2dz ghef.col /= $base ghef.col

# tellraw @a ["vdx1 ", {"score":{"name":"$v1dx","objective":"ghef.col"}},", ",{"score":{"name":"$v1dy","objective":"ghef.col"}},", ",{"score":{"name":"$v1dz","objective":"ghef.col"}}]
# tellraw @a ["vdx2 ", {"score":{"name":"$v2dx","objective":"ghef.col"}},", ",{"score":{"name":"$v2dy","objective":"ghef.col"}},", ",{"score":{"name":"$v2dz","objective":"ghef.col"}}]

# Adjust the velocities
scoreboard players operation @e[type=item_display,tag=ghef.o1] ghef.vel.x += $v1dx ghef.col
scoreboard players operation @e[type=item_display,tag=ghef.o1] ghef.vel.y += $v1dy ghef.col
scoreboard players operation @e[type=item_display,tag=ghef.o1] ghef.vel.z += $v1dz ghef.col

scoreboard players operation @e[type=item_display,tag=ghef.o2] ghef.vel.x -= $v2dx ghef.col
scoreboard players operation @e[type=item_display,tag=ghef.o2] ghef.vel.y -= $v2dy ghef.col
scoreboard players operation @e[type=item_display,tag=ghef.o2] ghef.vel.z -= $v2dz ghef.col

# tellraw @a ["ghef v1 ", {"score": {"name": "@e[type=item_display,tag=ghef.o1]","objective":"ghef.vel.x"}},", ", {"score": {"name": "@e[type=item_display,tag=ghef.o1]","objective":"ghef.vel.y"}},", ", {"score": {"name": "@e[type=item_display,tag=ghef.o1]","objective":"ghef.vel.z"}}]
# tellraw @a ["ghef v2 ", {"score": {"name": "@e[type=item_display,tag=ghef.o2]","objective":"ghef.vel.x"}},", ", {"score": {"name": "@e[type=item_display,tag=ghef.o2]","objective":"ghef.vel.y"}},", ", {"score": {"name": "@e[type=item_display,tag=ghef.o2]","objective":"ghef.vel.z"}}]

tag @e[type=item_display,tag=ghef.o1] remove ghef.o1
tag @e[type=item_display,tag=ghef.o2] remove ghef.o2