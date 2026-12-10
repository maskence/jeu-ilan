extends RefCounted
## Terrain grid traced from the hex map on page 6 of Wia 5. Odd rows are offset right.

const COLUMNS: int = 36
const ROWS: int = 30
const LAYOUT: Array[String] = [
	"................E.......LLLLLLLLLLLL",
	"........................LLLLLLLLLLLL",
	"........LLLLLLLLL.LLLL...LLLLLLLLLLL",
	".......LLLLLLLLLLLLLLLL..LLLLLLLLL..",
	"..#....LLLLLLLLLLLLLLLLL..S..LLLLL..",
	".##....LLLLLLLLLLLLLLLLL.SSS..LL...#",
	"#.##.......LLLLLLLLLLLLLLSSS........",
	"#####...E...LLLLLLLLLLLLSSS........#",
	"######..................SSS..E.....#",
	"#####.E................SSS.........#",
	"#####..................SSS.........#",
	"####..................SSS..........#",
	"####................LL..L.L........#",
	"###....#..##...FF..LLLLLLL......#.##",
	"###....###.#...FF..LLLLLLLL......###",
	"##....###.##..FF...LLLLLLLL.....####",
	"##....###.##...FF...LLLLLLL......###",
	"#....##..##....FF..LLLLLLLL.....####",
	"##...#....##...FF...LLLLLLL......###",
	"##..##...##...FF....LLLLLLL.....####",
	"##..###MMM##..FFF.....LLLLLL.....###",
	"##..###MM....FFF......LLLLL.....####",
	"##..####.....FFF.......LLLLL....####",
	"#..####.....FFFF......LLLLL.E..#####",
	"##..##......FF.F......LLLLLL...#####",
	"...##.......F.F......LLLLLL....#####",
	"........E......................#####",
	"................................####",
	"................................####",
	"...........................##.######",
]

const STEAM := "S"
const WOODS := "F"
const MIASMA := "M"
const ENTRENCHMENT := "E"
const LAKE := "L"
const WALL := "#"
const SPRITES := {
	".": preload("res://assets/terrain/open-ground.png"),
	STEAM: preload("res://assets/terrain/steam.png"),
	WOODS: preload("res://assets/terrain/dense-woods.png"),
	MIASMA: preload("res://assets/terrain/miasma.png"),
	ENTRENCHMENT: preload("res://assets/terrain/entrenchment.png"),
	LAKE: preload("res://assets/terrain/lake.png"),
	WALL: preload("res://assets/terrain/wall.png"),
}

const COLORS := {
	".": Color("73784e"), STEAM: Color("a88946"), WOODS: Color("305a38"),
	MIASMA: Color("844674"), ENTRENCHMENT: Color("a6bab0"),
	LAKE: Color("234564"), WALL: Color("5e5651"),
}

const DESCRIPTIONS := {
	".": "Open ground · 1 movement",
	STEAM: "Vapeur · Incoming attacks lose 20 hit",
	WOODS: "Bois dense · 3 movement · Can only be targeted from dense woods",
	MIASMA: "Miasme maléfique · Deal and take extra damage equal to 15% of the target’s max HP",
	ENTRENCHMENT: "Retranchement · +4 Vaillance · Heal 10% max HP at the start of your turn",
	LAKE: "Lac · Flying or aquatic units only",
	WALL: "Mur · Impassable",
}
