
## General Principles
Due to limits in Minecraft, any variables stored to represent a number in a scoreboard cannot exceed `46340`. This is because multiplying `46341` by itself exceeds the `32-bit` integer limit. That means that if we wanted `3`-decimal precision, our numbers are upper bound to `46.341`, if we wanted `4`-digit precision, we can only go up to `4.6341`.

I've personally made the decision here that `3` decimals for now is sufficient. If we find that this is not sufficient, we will need to look into the performance of floating point operations as an alternative, but for now it should be sufficient.

Therefore, all variables stored for `ghef` at this moment are stored as multiplied by `1000`.

# The Collision Logic
The collision system has 3 stages for attempting a collision with a convex polygon.

- **Stage 1**:  Test if a collision is possible at all using the normal of the surface, the direction the ball is moving and the position of the ball. If it is, we test to see if it hits the surface section of the polygon. If it does not, it either then will miss or hit an edge or corner.

- **Stage 2**: Test for collisions against any edges - the way the system does this is by constructing a half-cylinder (sliced down the normal of the polygon) along each edge, and testing for collisions against it with a ray. Since the radius of the cylinders matches `ghef`, hitting the cylinder with a ray is equivalent to `ghef` hitting the edge. If it doesn't hit, it will either miss or hit a corner.

- **Stage 3**: Test for collisions against any corners - the way the system does this is by constructing a sphere with the same radius as `ghef` at each corner, and cutting the spheres such that it does not intersect the cylinders in *Stage 2*. As in *Stage 2*, if a ray hits this sphere then `ghef` will as well.

The amazing part here is that all of these can be detected individually without relying on a previous stage, however we can re-use computed values as well to optimize here.

The relevance of this will be made obvious in the next section.

# The Collision Algorithm
Here we describe the full collision algorithm for resolving all collisions within the system.

1. For each ball in the system, set the current tick time to `50` and complete the following:
2. If a collision list is available, we can skip to step 6.k
2. For every polygon in the system, test for surface collision with `ghef`. Store a list of all collisions and the time it happens.
2. By using bounding spheres defined for each the corner and edge hitboxes, for all polygons that do not have an intersection already, test to see if these are close enough to `ghef`'s trajectory for it to hit.
2. If they are within range for each relevant polygon test all edges first and then corners. If a collision is found, no more need to be checked for the polygon - it should be stored in the same way as step 2.
2. Identify all collisions with other `ghef` not already calculated and store them in another list.
2. Once a collision list is found for each ball, identify the soonest collision if any within the tick time remaining for the current `ghef`.
2. Process the collision, doing any velocity and position changes if necessary. If a `ghef` collides with anything, remove all collision lists from that `ghef` and remove any collisions with this `ghef` from the `ghef` collision list.
2. Step the time forward by the amount of time equal to the soonest collision time.
2. Repeat from step 2 until there is no time left for the tick or there are no collisions for all `ghef`.
2. If there is any time remaining, step all `ghef`'s forward by the time remaining.
