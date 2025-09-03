
## Game scorebaords
scoreboard objectives add ghef.game dummy

## Ghef variables
scoreboard objectives add ghef.player_id dummy [{"text": "Ghef Player IDs "},{"text": "(ghef.player_id)","color":"gray"}]

scoreboard objectives add ghef.pos.x dummy [{"text": "Ghef Position X "},{"text": "(ghef.pos.x)","color":"gray"}]
scoreboard objectives add ghef.pos.y dummy [{"text": "Ghef Position Y "},{"text": "(ghef.pos.y)","color":"gray"}]
scoreboard objectives add ghef.pos.z dummy [{"text": "Ghef Position Z "},{"text": "(ghef.pos.z)","color":"gray"}]

scoreboard objectives add ghef.vel.x dummy [{"text": "Ghef Velocity X "},{"text": "(ghef.vel.x)","color":"gray"}]
scoreboard objectives add ghef.vel.y dummy [{"text": "Ghef Velocity Y "},{"text": "(ghef.vel.y)","color":"gray"}]
scoreboard objectives add ghef.vel.z dummy [{"text": "Ghef Velocity Z "},{"text": "(ghef.vel.z)","color":"gray"}]

scoreboard objectives add ghef.radius dummy [{"text": "Ghef Radius "},{"text": "(ghef.radius)","color":"gray"}]

scoreboard objectives add ghef.ccount dummy [{"text": "Ghef Collision Count "},{"text": "(ghef.ccount)","color":"gray"}]
scoreboard objectives add ghef.stopped dummy [{"text": "Ghef Stopped "},{"text": "(ghef.stopped)","color":"gray"}]

# ## Used for all calculations related to the collision engine, held separately to avoid variable conflicts
scoreboard objectives add ghef.col dummy [{"text": "Collision Calculation "},{"text": "(ghef.col)","color":"gray"}]
scoreboard objectives add ghef.col.id dummy [{"text": "Collision ID "},{"text": "(ghef.col.id)","color":"gray"}]
scoreboard objectives add ghef.col.is_quad dummy [{"text": "Collision: "},{"text":"Is Quad?","color":"yellow"},{"text": " (ghef.col.is_quad)","color":"gray"}]

# ## Used for storing all neccessary data for a 3 or 4 sided polygon on an entity
# # Defines a collision mask for what things need testing depending on prior tests and surrounding geometry
# # Stored as a product of up to 9 prime numbers
# scoreboard objectives add ghef.col.mask dummy [{"text": "Collision: "},{"text":"Mask","color":"yellow"},{"text": " (ghef.col.mask)","color":"gray"}]

# # Points on the polygon
scoreboard objectives add ghef.col.p0.x dummy [{"text": "Collision: "},{"text":"points[0].x","color":"yellow"},{"text": " (ghef.col.p0.x)","color":"gray"}]
scoreboard objectives add ghef.col.p0.y dummy [{"text": "Collision: "},{"text":"points[0].y","color":"yellow"},{"text": " (ghef.col.p0.y)","color":"gray"}]
scoreboard objectives add ghef.col.p0.z dummy [{"text": "Collision: "},{"text":"points[0].z","color":"yellow"},{"text": " (ghef.col.p0.z)","color":"gray"}]

scoreboard objectives add ghef.col.p1.x dummy [{"text": "Collision: "},{"text":"points[1].x","color":"yellow"},{"text": " (ghef.col.p1.x)","color":"gray"}]
scoreboard objectives add ghef.col.p1.y dummy [{"text": "Collision: "},{"text":"points[1].y","color":"yellow"},{"text": " (ghef.col.p1.y)","color":"gray"}]
scoreboard objectives add ghef.col.p1.z dummy [{"text": "Collision: "},{"text":"points[1].z","color":"yellow"},{"text": " (ghef.col.p1.z)","color":"gray"}]

scoreboard objectives add ghef.col.p2.x dummy [{"text": "Collision: "},{"text":"points[2].x","color":"yellow"},{"text": " (ghef.col.p2.x)","color":"gray"}]
scoreboard objectives add ghef.col.p2.y dummy [{"text": "Collision: "},{"text":"points[2].y","color":"yellow"},{"text": " (ghef.col.p2.y)","color":"gray"}]
scoreboard objectives add ghef.col.p2.z dummy [{"text": "Collision: "},{"text":"points[2].z","color":"yellow"},{"text": " (ghef.col.p2.z)","color":"gray"}]

scoreboard objectives add ghef.col.p3.x dummy [{"text": "Collision: "},{"text":"points[3].x","color":"yellow"},{"text": " (ghef.col.p3.x)","color":"gray"}]
scoreboard objectives add ghef.col.p3.y dummy [{"text": "Collision: "},{"text":"points[3].y","color":"yellow"},{"text": " (ghef.col.p3.y)","color":"gray"}]
scoreboard objectives add ghef.col.p3.z dummy [{"text": "Collision: "},{"text":"points[3].z","color":"yellow"},{"text": " (ghef.col.p3.z)","color":"gray"}]

# Surface normal of the polygon
scoreboard objectives add ghef.col.u.x dummy [{"text": "Collision: "},{"text":"normal.x","color":"yellow"},{"text": " (ghef.col.u.x)","color":"gray"}]
scoreboard objectives add ghef.col.u.y dummy [{"text": "Collision: "},{"text":"normal.y","color":"yellow"},{"text": " (ghef.col.u.y)","color":"gray"}]
scoreboard objectives add ghef.col.u.z dummy [{"text": "Collision: "},{"text":"normal.z","color":"yellow"},{"text": " (ghef.col.u.z)","color":"gray"}]

# Edge vectors of the polygon
scoreboard objectives add ghef.col.e0.x dummy [{"text": "Collision: "},{"text":"edges[0].x","color":"yellow"},{"text": " (ghef.col.e0.x)","color":"gray"}]
scoreboard objectives add ghef.col.e0.y dummy [{"text": "Collision: "},{"text":"edges[0].y","color":"yellow"},{"text": " (ghef.col.e0.y)","color":"gray"}]
scoreboard objectives add ghef.col.e0.z dummy [{"text": "Collision: "},{"text":"edges[0].z","color":"yellow"},{"text": " (ghef.col.e0.z)","color":"gray"}]

scoreboard objectives add ghef.col.e1.x dummy [{"text": "Collision: "},{"text":"edges[1].x","color":"yellow"},{"text": " (ghef.col.e1.x)","color":"gray"}]
scoreboard objectives add ghef.col.e1.y dummy [{"text": "Collision: "},{"text":"edges[1].y","color":"yellow"},{"text": " (ghef.col.e1.y)","color":"gray"}]
scoreboard objectives add ghef.col.e1.z dummy [{"text": "Collision: "},{"text":"edges[1].z","color":"yellow"},{"text": " (ghef.col.e1.z)","color":"gray"}]

scoreboard objectives add ghef.col.e2.x dummy [{"text": "Collision: "},{"text":"edges[2].x","color":"yellow"},{"text": " (ghef.col.e2.x)","color":"gray"}]
scoreboard objectives add ghef.col.e2.y dummy [{"text": "Collision: "},{"text":"edges[2].y","color":"yellow"},{"text": " (ghef.col.e2.y)","color":"gray"}]
scoreboard objectives add ghef.col.e2.z dummy [{"text": "Collision: "},{"text":"edges[2].z","color":"yellow"},{"text": " (ghef.col.e2.z)","color":"gray"}]

scoreboard objectives add ghef.col.e3.x dummy [{"text": "Collision: "},{"text":"edges[3].x","color":"yellow"},{"text": " (ghef.col.e3.x)","color":"gray"}]
scoreboard objectives add ghef.col.e3.y dummy [{"text": "Collision: "},{"text":"edges[3].y","color":"yellow"},{"text": " (ghef.col.e3.y)","color":"gray"}]
scoreboard objectives add ghef.col.e3.z dummy [{"text": "Collision: "},{"text":"edges[3].z","color":"yellow"},{"text": " (ghef.col.e3.z)","color":"gray"}]

# Edge Normals of the polygon
scoreboard objectives add ghef.col.en0.x dummy [{"text": "Collision: "},{"text":"edge_normals[0].x","color":"yellow"},{"text": " (ghef.col.en0.x)","color":"gray"}]
scoreboard objectives add ghef.col.en0.y dummy [{"text": "Collision: "},{"text":"edge_normals[0].y","color":"yellow"},{"text": " (ghef.col.en0.y)","color":"gray"}]
scoreboard objectives add ghef.col.en0.z dummy [{"text": "Collision: "},{"text":"edge_normals[0].z","color":"yellow"},{"text": " (ghef.col.en0.z)","color":"gray"}]

scoreboard objectives add ghef.col.en1.x dummy [{"text": "Collision: "},{"text":"edge_normals[1].x","color":"yellow"},{"text": " (ghef.col.en1.x)","color":"gray"}]
scoreboard objectives add ghef.col.en1.y dummy [{"text": "Collision: "},{"text":"edge_normals[1].y","color":"yellow"},{"text": " (ghef.col.en1.y)","color":"gray"}]
scoreboard objectives add ghef.col.en1.z dummy [{"text": "Collision: "},{"text":"edge_normals[1].z","color":"yellow"},{"text": " (ghef.col.en1.z)","color":"gray"}]

scoreboard objectives add ghef.col.en2.x dummy [{"text": "Collision: "},{"text":"edge_normals[2].x","color":"yellow"},{"text": " (ghef.col.en2.x)","color":"gray"}]
scoreboard objectives add ghef.col.en2.y dummy [{"text": "Collision: "},{"text":"edge_normals[2].y","color":"yellow"},{"text": " (ghef.col.en2.y)","color":"gray"}]
scoreboard objectives add ghef.col.en2.z dummy [{"text": "Collision: "},{"text":"edge_normals[2].z","color":"yellow"},{"text": " (ghef.col.en2.z)","color":"gray"}]

scoreboard objectives add ghef.col.en3.x dummy [{"text": "Collision: "},{"text":"edge_normals[3].x","color":"yellow"},{"text": " (ghef.col.en3.x)","color":"gray"}]
scoreboard objectives add ghef.col.en3.y dummy [{"text": "Collision: "},{"text":"edge_normals[3].y","color":"yellow"},{"text": " (ghef.col.en3.y)","color":"gray"}]
scoreboard objectives add ghef.col.en3.z dummy [{"text": "Collision: "},{"text":"edge_normals[3].z","color":"yellow"},{"text": " (ghef.col.en3.z)","color":"gray"}]

# Delta vectors from the polygon points to the ball - used mid-calculation
scoreboard objectives add ghef.col.d0.x dummy [{"text": "Collision: "},{"text":"deltas[0].x","color":"yellow"},{"text": " (ghef.col.d0.x)","color":"gray"}]
scoreboard objectives add ghef.col.d0.y dummy [{"text": "Collision: "},{"text":"deltas[0].y","color":"yellow"},{"text": " (ghef.col.d0.y)","color":"gray"}]
scoreboard objectives add ghef.col.d0.z dummy [{"text": "Collision: "},{"text":"deltas[0].z","color":"yellow"},{"text": " (ghef.col.d0.z)","color":"gray"}]

scoreboard objectives add ghef.col.d1.x dummy [{"text": "Collision: "},{"text":"deltas[1].x","color":"yellow"},{"text": " (ghef.col.d1.x)","color":"gray"}]
scoreboard objectives add ghef.col.d1.y dummy [{"text": "Collision: "},{"text":"deltas[1].y","color":"yellow"},{"text": " (ghef.col.d1.y)","color":"gray"}]
scoreboard objectives add ghef.col.d1.z dummy [{"text": "Collision: "},{"text":"deltas[1].z","color":"yellow"},{"text": " (ghef.col.d1.z)","color":"gray"}]

scoreboard objectives add ghef.col.d2.x dummy [{"text": "Collision: "},{"text":"deltas[2].x","color":"yellow"},{"text": " (ghef.col.d2.x)","color":"gray"}]
scoreboard objectives add ghef.col.d2.y dummy [{"text": "Collision: "},{"text":"deltas[2].y","color":"yellow"},{"text": " (ghef.col.d2.y)","color":"gray"}]
scoreboard objectives add ghef.col.d2.z dummy [{"text": "Collision: "},{"text":"deltas[2].z","color":"yellow"},{"text": " (ghef.col.d2.z)","color":"gray"}]

scoreboard objectives add ghef.col.d3.x dummy [{"text": "Collision: "},{"text":"deltas[3].x","color":"yellow"},{"text": " (ghef.col.d3.x)","color":"gray"}]
scoreboard objectives add ghef.col.d3.y dummy [{"text": "Collision: "},{"text":"deltas[3].y","color":"yellow"},{"text": " (ghef.col.d3.y)","color":"gray"}]
scoreboard objectives add ghef.col.d3.z dummy [{"text": "Collision: "},{"text":"deltas[3].z","color":"yellow"},{"text": " (ghef.col.d3.z)","color":"gray"}]

# Squared edge variables - used mid-calculation
scoreboard objectives add ghef.col.esq0 dummy [{"text": "Collision: "},{"text":"edge_squared[0]","color":"yellow"},{"text": " (ghef.col.esq0)","color":"gray"}]
scoreboard objectives add ghef.col.esq1 dummy [{"text": "Collision: "},{"text":"edge_squared[1]","color":"yellow"},{"text": " (ghef.col.esq1)","color":"gray"}]
scoreboard objectives add ghef.col.esq2 dummy [{"text": "Collision: "},{"text":"edge_squared[2]","color":"yellow"},{"text": " (ghef.col.esq2)","color":"gray"}]
scoreboard objectives add ghef.col.esq3 dummy [{"text": "Collision: "},{"text":"edge_squared[3]","color":"yellow"},{"text": " (ghef.col.esq3)","color":"gray"}]

# del helper variable - used mid-calculation
scoreboard objectives add ghef.col.del0 dummy [{"text": "Collision: "},{"text":"del[0]","color":"yellow"},{"text": " (ghef.col.del0)","color":"gray"}]
scoreboard objectives add ghef.col.del1 dummy [{"text": "Collision: "},{"text":"del[1]","color":"yellow"},{"text": " (ghef.col.del1)","color":"gray"}]
scoreboard objectives add ghef.col.del2 dummy [{"text": "Collision: "},{"text":"del[2]","color":"yellow"},{"text": " (ghef.col.del2)","color":"gray"}]
scoreboard objectives add ghef.col.del3 dummy [{"text": "Collision: "},{"text":"del[3]","color":"yellow"},{"text": " (ghef.col.del3)","color":"gray"}]

# nu helper variable - used mid-calculation
scoreboard objectives add ghef.col.nu0 dummy [{"text": "Collision: "},{"text":"nu[0]","color":"yellow"},{"text": " (ghef.col.nu0)","color":"gray"}]
scoreboard objectives add ghef.col.nu1 dummy [{"text": "Collision: "},{"text":"nu[1]","color":"yellow"},{"text": " (ghef.col.nu1)","color":"gray"}]
scoreboard objectives add ghef.col.nu2 dummy [{"text": "Collision: "},{"text":"nu[2]","color":"yellow"},{"text": " (ghef.col.nu2)","color":"gray"}]
scoreboard objectives add ghef.col.nu3 dummy [{"text": "Collision: "},{"text":"nu[3]","color":"yellow"},{"text": " (ghef.col.nu3)","color":"gray"}]

# delp helper variable - used mid-calculation
scoreboard objectives add ghef.col.delp0 dummy [{"text": "Collision: "},{"text":"delp[0]","color":"yellow"},{"text": " (ghef.col.delp0)","color":"gray"}]
scoreboard objectives add ghef.col.delp1 dummy [{"text": "Collision: "},{"text":"delp[1]","color":"yellow"},{"text": " (ghef.col.delp1)","color":"gray"}]
scoreboard objectives add ghef.col.delp2 dummy [{"text": "Collision: "},{"text":"delp[2]","color":"yellow"},{"text": " (ghef.col.delp2)","color":"gray"}]
scoreboard objectives add ghef.col.delp3 dummy [{"text": "Collision: "},{"text":"delp[3]","color":"yellow"},{"text": " (ghef.col.delp3)","color":"gray"}]

# Initial variables

scoreboard players set $gravity ghef.col 1200
scoreboard players set $restit ghef.col 500
scoreboard players set $bouncex ghef.col 900
scoreboard players set $bouncey ghef.col 100
scoreboard players set $bouncez ghef.col 900
scoreboard players set $base ghef.col 1000
scoreboard players set $half_base ghef.col 500
scoreboard players set $basesq ghef.col 1000000
scoreboard players set $-base ghef.col -1000
scoreboard players set #2 ghef.col 2
scoreboard players set $timestep ghef.col 50
scoreboard players set $v_threshold ghef.col 10

forceload add 0 0
summon item_display 0.0 0.0 0.0 {UUID:[I;0,-1796276224,0,0]}

