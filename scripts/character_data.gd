class_name CharacterData
extends Resource
## One resource represents one unique character. Battle state is stored separately.

const WeaponDefinition = preload("res://scripts/weapon_data.gd")
const ArmorDefinition = preload("res://scripts/armor_data.gd")
const EquipmentRules = preload("res://scripts/equipment_rules.gd")

@export var character_name: String = "Character"
@export var portrait: Texture2D
@export var flying: bool = false
@export var aquatic: bool = false

@export_group("Equipment")
@export_enum("Unclassified", "Frontliner", "Artilleur", "Escarmoucheur", "Médic", "Ingénieur", "Disruptif", "Chargeur", "Poursuiveur", "Menace") var role: String = "Unclassified"
@export var weapons: Array[WeaponDefinition] = []
## Slot numbers start at 1. Slots beyond the class limit and forbidden weapon categories leave the unit unarmed.
@export_range(1, 3, 1) var equipped_weapon_slot: int = 1
## Eligible armor must match the class's category or name the class as an exception.
@export var armor: ArmorDefinition

@export_group("Stats")
@export_range(0, 99, 1) var movement: int = 3
## Each point grants 1 max HP.
@export_range(1, 999, 1) var puissance: int = 10
## Adds to damage and helps qualify for a follow-up strike.
@export_range(0, 999, 1) var furie: int = 1
## Reduces incoming damage. Exceed the weapon's Weight to ignore it in combat.
@export_range(0, 999, 1) var vaillance: int = 0
## Adds to accuracy and priority.
@export_range(0, 999, 1) var dexterite: int = 0
@export_range(0, 999, 1) var elan: int = 1
## Affects criticals and makes opponents less likely to qualify for counters and follow-ups.
@export_range(0, 999, 1) var temperance: int = 0


func active_weapon() -> WeaponDefinition:
	var rules: Dictionary = EquipmentRules.CLASSES.get(role, {})
	if equipped_weapon_slot < 1 or equipped_weapon_slot > mini(weapons.size(), int(rules.get("slots", 3))):
		return null
	var weapon: WeaponDefinition = weapons[equipped_weapon_slot - 1]
	if weapon == null or (not rules.is_empty() and weapon.category not in rules["weapons"]):
		return null
	return weapon


func active_armor() -> ArmorDefinition:
	var rules: Dictionary = EquipmentRules.CLASSES.get(role, {})
	if armor != null and (rules.is_empty() or armor.category == rules["armor"] or role in armor.allowed_role_exceptions):
		return armor
	return null


func innate_weaknesses() -> Array:
	var rules: Dictionary = EquipmentRules.CLASSES.get(role, {})
	return rules.get("weaknesses", [])


func _set(property: StringName, value: Variant) -> bool:
	# Load older character resources with their original stat values.
	match property:
		&"damage":
			furie = int(value)
		&"max_hp":
			puissance = int(value)
		&"equipped_weapon":
			if value is WeaponDefinition and weapons.is_empty():
				weapons.append(value)
		&"attack_range":
			# Range is now stored on the weapon.
			pass
		_:
			return false
	return true
