extends RefCounted

# Each entry defines the weapon slots, permitted gear categories, and innate weaknesses.
const CLASSES := {
	"Frontliner": {"slots": 2, "weapons": ["Épée", "Hast"], "armor": "Lourde", "weaknesses": []},
	"Artilleur": {"slots": 1, "weapons": ["Canon"], "armor": "Vêtement", "weaknesses": []},
	"Escarmoucheur": {"slots": 1, "weapons": ["Hache", "Masse"], "armor": "Légère", "weaknesses": []},
	"Médic": {"slots": 1, "weapons": ["Hast"], "armor": "Vêtement", "weaknesses": []},
	"Ingénieur": {"slots": 1, "weapons": ["Masse"], "armor": "Vêtement", "weaknesses": []},
	"Disruptif": {"slots": 2, "weapons": ["Tome"], "armor": "Vêtement", "weaknesses": []},
	"Chargeur": {"slots": 2, "weapons": ["Hast", "Hache"], "armor": "Légère", "weaknesses": ["Vent"]},
	"Poursuiveur": {"slots": 3, "weapons": ["Tome monstrueux"], "armor": "Légère", "weaknesses": ["Sacré"]},
	"Menace": {"slots": 3, "weapons": ["Masse", "Épée"], "armor": "Lourde", "weaknesses": ["Anti-cuirassé", "Feu"]},
}
