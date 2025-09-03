
# If we're not a quad, exit running the triangle intersect. Otherwise, run the quad intersect.
execute if score @s ghef.col.is_quad matches 1 run return run function ghef:physics/collision/shape/convex_quad/intersect
function ghef:physics/collision/shape/triangle/intersect