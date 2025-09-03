
tag @s add ghef.ball

scoreboard players set @s ghef.pos.x 20000
scoreboard players set @s ghef.pos.y -59600
scoreboard players set @s ghef.pos.z -3000

scoreboard players set @s ghef.vel.x 3000
scoreboard players set @s ghef.vel.y 3000
scoreboard players set @s ghef.vel.z 0

scoreboard players set @s ghef.radius 125
scoreboard players set @s ghef.stopped 0

execute store result score @s ghef.vel.z run random value -200..200
execute store result score @s ghef.vel.x run random value -200..200
execute store result score @s ghef.vel.y run random value 2800..5000

data modify entity @s item.id set value "verdant_froglight"
data modify entity @s transformation.scale set value [0.25f,0.25f,0.25f]
# data modify entity @s transformation.translation set value [-0.125f,-0.125f,-0.125f]
data modify entity @s teleport_duration set value 1

