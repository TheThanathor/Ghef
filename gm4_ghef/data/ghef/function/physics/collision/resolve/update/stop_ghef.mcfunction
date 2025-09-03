scoreboard players set @s ghef.vel.x 0
scoreboard players set @s ghef.vel.y 0
scoreboard players set @s ghef.vel.z 0
scoreboard players set @s ghef.stopped 1

tellraw @a [{"text":"stop ","color":"#f26df5"},{"score": {"name": "@s","objective": "ghef.col.id"},"color":"#fff943"}]