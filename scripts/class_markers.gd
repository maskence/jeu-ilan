extends RefCounted
## Overhead equipment silhouettes, in local coordinates around the unit center.

const SILHOUETTES := {
	# Broad shield
	"Frontliner": [[
		Vector2(-18, -12), Vector2(0, -18), Vector2(18, -12), Vector2(15, 5),
		Vector2(9, 14), Vector2(0, 20), Vector2(-9, 14), Vector2(-15, 5),
	]],
	# Cannon and two wheels
	"Artilleur": [
		[Vector2(-6, -20), Vector2(6, -20), Vector2(6, 15), Vector2(-6, 15)],
		[Vector2(-17, -4), Vector2(-10, -4), Vector2(-10, 17), Vector2(-17, 17)],
		[Vector2(10, -4), Vector2(17, -4), Vector2(17, 17), Vector2(10, 17)],
	],
	# Paired daggers
	"Escarmoucheur": [
		[Vector2(-19, -16), Vector2(-5, -6), Vector2(-8, 4), Vector2(-4, 12),
			Vector2(-11, 17), Vector2(-15, 7), Vector2(-20, 1)],
		[Vector2(19, -16), Vector2(5, -6), Vector2(8, 4), Vector2(4, 12),
			Vector2(11, 17), Vector2(15, 7), Vector2(20, 1)],
	],
	# Medic's cross
	"Médic": [[
		Vector2(-6, -18), Vector2(6, -18), Vector2(6, -6), Vector2(18, -6),
		Vector2(18, 6), Vector2(6, 6), Vector2(6, 18), Vector2(-6, 18),
		Vector2(-6, 6), Vector2(-18, 6), Vector2(-18, -6), Vector2(-6, -6),
	]],
	# Mallet
	"Ingénieur": [[
		Vector2(-18, -16), Vector2(18, -16), Vector2(18, -5), Vector2(5, -5),
		Vector2(5, 19), Vector2(-5, 19), Vector2(-5, -5), Vector2(-18, -5),
	]],
	# Spell burst
	"Disruptif": [[
		Vector2(0, -20), Vector2(6, -6), Vector2(20, 0), Vector2(6, 6),
		Vector2(0, 20), Vector2(-6, 6), Vector2(-20, 0), Vector2(-6, -6),
	]],
	# Downward-pointed charging pennant
	"Chargeur": [
		[Vector2(-18, -14), Vector2(0, -3), Vector2(18, -14), Vector2(18, -4),
			Vector2(0, 7), Vector2(-18, -4)],
		[Vector2(-18, 0), Vector2(0, 11), Vector2(18, 0), Vector2(18, 10),
			Vector2(0, 21), Vector2(-18, 10)],
	],
	# Tracking eye with open center
	"Poursuiveur": [
		[Vector2(-21, 0), Vector2(-9, -11), Vector2(9, -11), Vector2(21, 0),
			Vector2(9, -4), Vector2(-9, -4)],
		[Vector2(-21, 0), Vector2(-9, 4), Vector2(9, 4), Vector2(21, 0),
			Vector2(9, 11), Vector2(-9, 11)],
		[Vector2(0, -7), Vector2(7, 0), Vector2(0, 7), Vector2(-7, 0)],
	],
	# Horned helmet
	"Menace": [[
		Vector2(-21, -15), Vector2(-10, -7), Vector2(-6, -12), Vector2(6, -12),
		Vector2(10, -7), Vector2(21, -15), Vector2(17, 3), Vector2(13, 8),
		Vector2(13, 16), Vector2(4, 16), Vector2(0, 10), Vector2(-4, 16),
		Vector2(-13, 16), Vector2(-13, 8), Vector2(-17, 3),
	]],
}


static func draw(on: CanvasItem, role: String, center: Vector2, ink: Color) -> bool:
	if not SILHOUETTES.has(role):
		return false
	for part: Array in SILHOUETTES[role]:
		var polygon := PackedVector2Array()
		for point: Vector2 in part:
			polygon.append(center + point)
		on.draw_colored_polygon(polygon, ink)
	return true
