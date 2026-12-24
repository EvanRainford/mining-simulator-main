extends Node3D
# The stone is used to buy pickaxe upgrades
var stone= 0
var hits_left= 3
var pickaxe= 1
var damage= 1
var pickaxe_name= "Wood"
var next_upgrade= "Stone - 2 stone"
var message= "Move close, then click the rock"
@onready var rock= $Rock
@onready var player= $"../Player"
@onready var info= $CanvasLayer/Label
@onready var shop= $CanvasLayer/ShopButton
func _ready():
	rock.input_event.connect(_on_rock_input)
	info.position = Vector2(20, 20)
	info.add_theme_font_size_override("font_size", 24)
	# Shop button
	shop.position = Vector2(20, 140)
	shop.size = Vector2(300, 50)
	shop.text = "SHOP: Buy next pickaxe"
	shop.add_theme_font_size_override("font_size", 24)
	shop.focus_mode = Control.FOCUS_NONE
	shop.pressed.connect(upgrade_pickaxe)
	update_info()
# A left click on the rock mines it
func _on_rock_input(_camera, event, _position, _normal, _shape_idx):
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_LEFT and rock.visible:
			mine_rock()
func mine_rock():
	if player.global_position.distance_to(rock.global_position) > 5.0:
		message = "Move closer to the rock"
		update_info()
		return
	hits_left -= damage
	message = "Rock health: " + str(hits_left)
	if hits_left <= 0:
		stone += 1
		if pickaxe == 4:
			stone += 1
		message = "Rock returns in 3 seconds"
		rock.hide()
		rock.collision_layer = 0
		update_info()
		await get_tree().create_timer(3.0).timeout
		hits_left = 3
		rock.show()
		rock.collision_layer = 1
		message = "Rock is back!"
	update_info()
func upgrade_pickaxe():
	if pickaxe == 1 and stone >= 2:
		stone -= 2
		pickaxe = 2
		damage = 2
		pickaxe_name = "Stone"
		next_upgrade = "Iron - 3 stone"
		message = "Stone pickaxe: 2 damage"
	elif pickaxe == 2 and stone >= 3:
		stone -= 3
		pickaxe = 3
		damage = 3
		pickaxe_name = "Iron"
		next_upgrade = "Diamond - 4 stone"
		message = "Iron pickaxe: 3 damage"
	elif pickaxe == 3 and stone >= 4:
		stone -= 4
		pickaxe = 4
		pickaxe_name = "Diamond"
		next_upgrade = "Max"
		message = "Diamond pickaxe: 2 stone per rock"
	elif pickaxe == 4:
		message = "Your pickaxe is fully upgraded"
	else:
		message = "Not enough stone"
	update_info()
func update_info():
	info.text = "Stone: " + str(stone) + " | Pickaxe: " + pickaxe_name
	info.text += "\nNext: " + next_upgrade
	info.text += "\n" + message
