
scoreboard players remove @s ghef.vel.y 1200


scoreboard players operation $v.x gf.geo = @s ghef.vel.x
scoreboard players operation $v.y gf.geo = @s ghef.vel.y
scoreboard players operation $v.z gf.geo = @s ghef.vel.z

scoreboard players operation $c.x gf.geo = @s ghef.pos.x
scoreboard players operation $c.y gf.geo = @s ghef.pos.y
scoreboard players operation $c.z gf.geo = @s ghef.pos.z

scoreboard players set $r gf.geo 125

function test:quad/intersect/test

scoreboard players operation #min gf.geo = $min_hit gf.geo
scoreboard players operation $min_hit gf.geo < $min_time gf.geo
# execute if score $min_hit gf.geo matches 51.. run return 0

execute if score $min_hit gf.geo matches 0 run scoreboard players set @s ghef.vel.y 0

scoreboard players operation #sx gf.geo = $v.x gf.geo
scoreboard players operation #sy gf.geo = $v.y gf.geo
scoreboard players operation #sz gf.geo = $v.z gf.geo

scoreboard players operation #sx gf.geo *= $min_hit gf.geo
scoreboard players operation #sy gf.geo *= $min_hit gf.geo
scoreboard players operation #sz gf.geo *= $min_hit gf.geo

scoreboard players operation #sx gf.geo /= $base gf.geo
scoreboard players operation #sy gf.geo /= $base gf.geo
scoreboard players operation #sz gf.geo /= $base gf.geo

# tellraw @a [{"score": {"name": "#sx", "objective": "gf.geo"}},", ",{"score": {"name": "#sy", "objective": "gf.geo"}},", ",{"score": {"name": "#sz", "objective": "gf.geo"}}]

scoreboard players operation @s ghef.pos.x += #sx gf.geo
scoreboard players operation @s ghef.pos.y += #sy gf.geo
scoreboard players operation @s ghef.pos.z += #sz gf.geo

execute store result entity @s Pos[0] double 0.001 run scoreboard players get @s ghef.pos.x
execute store result entity @s Pos[1] double 0.001 run scoreboard players get @s ghef.pos.y
execute store result entity @s Pos[2] double 0.001 run scoreboard players get @s ghef.pos.z

execute if score #min gf.geo matches ..50 run scoreboard players operation @s ghef.vel.y *= $bounce gf.geo
execute if score #min gf.geo matches ..50 run scoreboard players operation @s ghef.vel.y /= $base gf.geo
execute if score #min gf.geo matches ..50 run say bounce!