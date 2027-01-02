extends StaticBody3D

# Change these values in the Inspector for each rock.
@export var ore_name = "Stone"
@export var pickaxe_needed = 1
@export var pickaxe_name = "Wood"
@export var value = 1
@export var max_health = 3

var health = 3
@onready var game = get_parent()

func _ready():
	health = max_health
	input_event.connect(_on_click)
	var material = StandardMaterial3D.new()
	material.albedo_color = Color("89979f")
	if ore_name == "Iron":
		material.albedo_color = Color("b96d50")
	elif ore_name == "Gold":
		material.albedo_color = Color("efbd4a")
	elif ore_name == "Diamond":
		material.albedo_color = Color("53d7df")
	$MeshInstance3D.material_override = material
	
func _on_click(_camera, event, _position, _normal, _shape):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT and visible:
		mine()
			
func mine():
	if game.pickaxe < pickaxe_needed:
		game.message = ore_name + " needs a " + pickaxe_name + " pickaxe"
		game.update_info()
		return
	if game.player.global_position.distance_to(global_position) > 5.0:
		game.message = "Move closer to " + ore_name
		game.update_info()
		return
	health=health - game.damage
	if health > 0:
		game.message = ore_name + " health: " + str(health)
		game.update_info()
		return
	game.coins=game.coins+value
	
	game.message = "Mined " + ore_name + "! +" + str(value) + " coins"
	game.record_ore(ore_name)
	game.update_info()
	visible = false
	await get_tree().create_timer(3.0).timeout
	health = max_health
	visible = true
