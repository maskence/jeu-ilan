class_name ArmorData
extends Resource

@export var armor_name: String = "Armor"
@export_enum("Lourde", "Légère", "Vêtement") var category: String = "Vêtement"
@export var weaknesses: Array[String] = []
## Additional classes that can wear this specific piece.
@export var allowed_role_exceptions: Array[String] = []
## Bonus to the next opening strike for each hex of the wearer's last move.
@export_range(0, 10, 1) var damage_per_hex_moved: int = 0
