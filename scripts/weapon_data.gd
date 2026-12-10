class_name WeaponData
extends Resource

@export var weapon_name: String = "Weapon"
@export_enum("Épée", "Hast", "Hache", "Masse", "Canon", "Tome", "Tome monstrueux") var category: String = "Épée"
@export_enum("Tranchant", "Perçant", "Contondant", "Vent", "Feu", "Anti-cuirassé", "Sacré") var damage_type: String = "Tranchant"
@export_range(1, 99, 1) var attack_range: int = 1
@export var equipped_weaknesses: Array[String] = []
@export_range(1, 2, 1) var type_bonus_multiplier: int = 1
@export_range(0, 999, 1) var attack: int = 1
## Base chance to hit, as a percentage.
@export_range(0, 100, 1, "suffix:%") var precision: int = 95
@export_range(0, 999, 1) var weight: int = 1
@export_range(0, 100, 1, "suffix:%") var crit: int = 0
