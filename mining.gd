extends Node3D
# coins for upgrades
var coins= 0
var hits_left= 3
var pickaxe= 1
var damage= 1
var pickaxe_name= "Wood"
var next_upgrade= "Stone - 2 coins"
var message= "Move close, then click the rock"
var got_iron= false
var got_gold= false
var got_diamond= false
@onready var rock= $Rock
@onready var player= $"../Player"
@onready var info= $CanvasLayer/Label
@onready var shop= $CanvasLayer/ShopButton
func _ready():
	# info panel
	var panel= ColorRect.new()
	panel.position = Vector2(0, 400)
	panel.size = Vector2(1152, 248)
	panel.color = Color(0.04, 0.09, 0.13, 0.9)
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	$CanvasLayer.add_child(panel)
	$CanvasLayer.move_child(panel, 0)
	var title= Label.new()
	title.text = "MINING SIMULATOR"
	title.position = Vector2(790, 410)
	title.add_theme_font_size_override("font_size", 28)
	title.add_theme_color_override("font_color", Color("ffda77"))
	$CanvasLayer.add_child(title)
	info.position = Vector2(24, 410)
	info.add_theme_font_size_override("font_size", 20)
	# Shop button
	shop.position = Vector2(790, 560)
	shop.size = Vector2(300, 50)
	shop.text = "SHOP: Buy next pickaxe"
	shop.add_theme_font_size_override("font_size", 24)
	shop.focus_mode = Control.FOCUS_NONE
	shop.pressed.connect(upgrade_pickaxe)
	update_info()
func upgrade_pickaxe():
	if pickaxe == 1 and coins >= 2:
		coins -= 2
		pickaxe = 2
		damage = 2
		pickaxe_name = "Stone"
		next_upgrade = "Iron - 3 coins"
		message = "Stone pickaxe: 2 damage"
	elif pickaxe == 2 and coins >= 3:
		coins -= 3
		pickaxe = 3
		damage = 3
		pickaxe_name = "Iron"
		next_upgrade = "Diamond - 4 coins"
		message = "Iron pickaxe: 3 damage"
	elif pickaxe == 3 and coins >= 4:
		coins -= 4
		pickaxe = 4
		damage = 4
		pickaxe_name = "Diamond"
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
	info.text += "\nGoal: mine Iron, Gold and Diamond"
	info.text += "\nOrange: Iron | Yellow: Gold | Blue: Diamond"
	info.text += "\nMove: WASD / arrows | Click to mine"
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
