extends Node3D
# coins for upgrades
var coins= 0
var pickaxe= 1
var damage= 1
var pickaxe_name= "Wood"
var next_upgrade= "Stone - 2 coins"
var message= "Move close, then click the rock"
var got_iron= false
var got_gold= false
var got_diamond= false
@onready var player= $"../Player"
@onready var pickaxe_head= $"../Player/PickaxeHandle/PickaxeHead"
@onready var info= $CanvasLayer/Label
@onready var shop= $CanvasLayer/ShopButton
func _ready():
	# info panel
	var panel= ColorRect.new()
	panel.position = Vector2(0, 430)
	panel.size = Vector2(1152, 218)
	panel.color = Color("40372e")
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	$CanvasLayer.add_child(panel)
	$CanvasLayer.move_child(panel, 0)
	info.position = Vector2(24, 440)
	info.add_theme_font_size_override("font_size", 20)
	# Shop button
	shop.position = Vector2(790, 560)
	shop.size = Vector2(300, 50)
	shop.text = "Buy pickaxe"
	shop.add_theme_font_size_override("font_size", 24)
	shop.focus_mode = Control.FOCUS_NONE
	# Signal tutorial: https://www.youtube.com/watch?v=T77UppeZtnk
	# When the button is pressed, upgrade the pickaxe.
	shop.pressed.connect(upgrade_pickaxe)
	update_info()
func upgrade_pickaxe():
	if pickaxe == 1 and coins >= 2:
		coins -= 2
		pickaxe = 2
		damage = 2
		pickaxe_name = "Stone"
		pickaxe_head.material.albedo_color = Color("777777")
		next_upgrade = "Iron - 3 coins"
		message = "Stone pickaxe: 2 damage"
	elif pickaxe == 2 and coins >= 3:
		coins -= 3
		pickaxe = 3
		damage = 3
		pickaxe_name = "Iron"
		next_upgrade = "Diamond - 4 coins"
		pickaxe_head.material.albedo_color = Color("c9cdd1")
		message = "Iron pickaxe: 3 damage"
	elif pickaxe == 3 and coins >= 4:
		coins -= 4
		pickaxe = 4
		damage = 4
		pickaxe_name = "Diamond"
		pickaxe_head.material.albedo_color = Color("40dce8")
		next_upgrade = "Max"
		message = "Diamond pickaxe: 4 damage!"
	elif pickaxe == 4:
		message = "Your pickaxe is fully upgraded"
	else:
		message = "Not enough coins"
	update_info()
func update_info():
	info.text = "Coins: " + str(coins) + " | Pickaxe: " + pickaxe_name
	info.text += "\nNext: " + next_upgrade
	info.text += "\n" + message
	info.text += "\nGoal: Orange Iron | Yellow Gold | Blue Diamond"
	info.text += "\nMove: WASD | Click to mine"
	info.text += "\nFound:"
	if got_iron:
		info.text += " Iron"
	if got_gold:
		info.text += " Gold"
	if got_diamond:
		info.text += " Diamond"


func record_ore(ore_name):
	if ore_name == "Iron":
		got_iron = true
	elif ore_name == "Gold":
		got_gold = true
	elif ore_name == "Diamond":
		got_diamond = true
	if got_iron and got_gold and got_diamond:
		message = "YOU WIN! You mined all 3 ores!"
