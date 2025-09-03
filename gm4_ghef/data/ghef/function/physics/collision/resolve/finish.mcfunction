
# No balls collided with anything, so just move all balls forward as normal
tellraw @a [{"text":"finish ","color":"#42e445"},{"score":{"name": "$tick_time","objective": "ghef.col"},"color":"white"}]
scoreboard players operation $hit_time ghef.col = $tick_time ghef.col
execute if score $hit_time ghef.col matches 1.. as @e[type=item_display,tag=ghef.ball,scores={ghef.stopped=0}] run function ghef:physics/collision/resolve/update/step