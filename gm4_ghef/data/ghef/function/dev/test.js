// /data modify storage ghef:collision maps set value {dev:{center:[20.0f,-60.0f,-3.0f],collision_map:[{points:[[25.0f,-60.0f,2f],[25.0f,-60.0f,-8.0f],[15.0f,-60.0f,-8.0f],[15.0f,-60.0f,2f]],edges:[[0f,0f,-10f],[-10f,0f,0f],[0f,0f,10f],[10f,0f,0f]],edge_normals:[[10f,0f,0f],[0f,0f,-10f],[-10f,0f,0f],[0f,0f,10f]],edge_squared:[100,100,100,100],normal:[0f,1f,0f]}]}}
///data modify storage ghef:collision maps set value {dev:{center:[20f,-60f,-3f],collision_map:[{points:[[25f,-60f,2f],[25f,-60f,-8f],[15f,-60f,-8f],[15f,-60f,2f]],edges:[[0f,0f,-10f],[-10f,0f,0f],[0f,0f,10f],[10f,0f,0f]],edge_normals:[[10f,-6.123233995736766e-16f,0f],[0f,0f,-10f],[-10f,6.123233995736766e-16f,0f],[0f,0f,10f]],edge_squared:[100f,100f,100f,100f],normal:[6.123233995736766e-17f,1f,0f]}]}}
const center = [20, -53, -3]
const size = [30, 30]
const angle = Math.PI * 0.5 + 0.2

const normal = [Math.cos(angle), Math.sin(angle), 0]
const d = normal[0] * center[0] + normal[1] * center[1] + normal[2] * center[2]

// nx * x + ny * y = d
// y = (d - nx * x) / ny

//sx/2, sz/2 
const low = Math.min()

const p1 = [center[0] + size[0] / 2, (d - (normal[0] * (center[0] + size[0])) / 2) / normal[1], center[2] + size[1] / 2]
const p2 = [center[0] + size[0] / 2, (d - (normal[0] * (center[0] + size[0])) / 2) / normal[1], center[2] + -size[1] / 2]
const p3 = [center[0] + -size[0] / 2, (d - (normal[0] * (center[0] - size[0])) / 2) / normal[1], center[2] + -size[1] / 2]
const p4 = [center[0] + -size[0] / 2, (d - (normal[0] * (center[0] - size[0])) / 2) / normal[1], center[2] + size[1] / 2]

const e1 = [p2[0] - p1[0], p2[1] - p1[1], p2[2] - p1[2]]
const e2 = [p3[0] - p2[0], p3[1] - p2[1], p3[2] - p2[2]]
const e3 = [p4[0] - p3[0], p4[1] - p3[1], p4[2] - p3[2]]
const e4 = [p1[0] - p4[0], p1[1] - p4[1], p1[2] - p4[2]]

const el1 = e1[0] * e1[0] + e1[1] * e1[1] + e1[2] * e1[2]
const el2 = e2[0] * e2[0] + e2[1] * e2[1] + e2[2] * e2[2]
const el3 = e3[0] * e3[0] + e3[1] * e3[1] + e3[2] * e3[2]
const el4 = e4[0] * e4[0] + e4[1] * e4[1] + e4[2] * e4[2]

const en1 = [e1[1] * normal[2] - e1[2] * normal[1], e1[2] * normal[0] - e1[0] * normal[2], e1[0] * normal[1] - e1[1] * normal[0]]
const en2 = [e2[1] * normal[2] - e2[2] * normal[1], e2[2] * normal[0] - e2[0] * normal[2], e2[0] * normal[1] - e2[1] * normal[0]]
const en3 = [e3[1] * normal[2] - e3[2] * normal[1], e3[2] * normal[0] - e3[0] * normal[2], e3[0] * normal[1] - e3[1] * normal[0]]
const en4 = [e4[1] * normal[2] - e4[2] * normal[1], e4[2] * normal[0] - e4[0] * normal[2], e4[0] * normal[1] - e4[1] * normal[0]]

console.log(`/data modify storage ghef:collision maps set value {dev:{center:[${center[0].toFixed(2)}f,${center[1].toFixed(2)}f,${center[2].toFixed(2)}f],collision_map:[{points:[[${p1[0].toFixed(2)}f,${p1[1].toFixed(2)}f,${p1[2].toFixed(2)}f],[${p2[0].toFixed(2)}f,${p2[1].toFixed(2)}f,${p2[2].toFixed(2)}f],[${p3[0].toFixed(2)}f,${p3[1].toFixed(2)}f,${p3[2].toFixed(2)}f],[${p4[0].toFixed(2)}f,${p4[1].toFixed(2)}f,${p4[2].toFixed(2)}f]],edges:[[${e1[0].toFixed(2)}f,${e1[1].toFixed(2)}f,${e1[2].toFixed(2)}f],[${e2[0].toFixed(2)}f,${e2[1].toFixed(2)}f,${e2[2].toFixed(2)}f],[${e3[0].toFixed(2)}f,${e3[1].toFixed(2)}f,${e3[2].toFixed(2)}f],[${e4[0].toFixed(2)}f,${e4[1].toFixed(2)}f,${e4[2].toFixed(2)}f]],edge_normals:[[${en1[0].toFixed(2)}f,${en1[1].toFixed(2)}f,${en1[2].toFixed(2)}f],[${en2[0].toFixed(2)}f,${en2[1].toFixed(2)}f,${en2[2].toFixed(2)}f],[${en3[0].toFixed(2)}f,${en3[1].toFixed(2)}f,${en3[2].toFixed(2)}f],[${en4[0].toFixed(2)}f,${en4[1].toFixed(2)}f,${en4[2].toFixed(2)}f]],edge_squared:[${el1.toFixed(2)}f,${el2.toFixed(2)}f,${el3.toFixed(2)}f,${el4.toFixed(2)}f],normal:[${normal[0].toFixed(2)}f,${normal[1].toFixed(2)}f,${normal[2].toFixed(2)}f]}]}}`)