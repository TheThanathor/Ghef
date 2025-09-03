
# Step the ghef forward
# We do not need to renormalize with map position here since it is relative
scoreboard players operation #hx ghef.col = @s ghef.vel.x
scoreboard players operation #hy ghef.col = @s ghef.vel.y
scoreboard players operation #hz ghef.col = @s ghef.vel.z
scoreboard players operation #hx ghef.col *= $hit_time ghef.col
scoreboard players operation #hy ghef.col *= $hit_time ghef.col
scoreboard players operation #hz ghef.col *= $hit_time ghef.col
scoreboard players operation #hx ghef.col /= $base ghef.col
scoreboard players operation #hy ghef.col /= $base ghef.col
scoreboard players operation #hz ghef.col /= $base ghef.col
scoreboard players operation @s ghef.pos.x += #hx ghef.col
scoreboard players operation @s ghef.pos.y += #hy ghef.col
scoreboard players operation @s ghef.pos.z += #hz ghef.col

tellraw @a [{"text":"move ","color":"#f26df5"},{"score": {"name": "@s","objective": "ghef.col.id"},"color":"#fff943"}," ",{"score": {"name": "$hit_time","objective": "ghef.col"},"color":"#43ff59"}," ",{"score": {"name": "@s","objective": "ghef.vel.x"},"color":"white"},{"text":", ","color":"white"},{"score": {"name": "@s","objective": "ghef.vel.y"},"color":"white"},{"text":", ","color":"white"},{"score": {"name": "@s","objective": "ghef.vel.z"},"color":"white"}]