
# Ran as a polygon, @e[type=marker,tag=ghef.compute_collision] is the relevant ghef.

execute \
unless function ghef:physics/collision/shape/convex_quad/surface/test \
unless function ghef:physics/collision/shape/convex_quad/edge/test \
unless function ghef:physics/collision/shape/convex_quad/corner/test \
run return fail

return 1