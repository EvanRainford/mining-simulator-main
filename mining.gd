extends Node3D
# The coins is used to buy pickaxe upgrades
var coins = 0
var pickaxe = 1
var damage = 1
var pickaxe_name = "Wood"
var next_upgrade = "Stone - 2 coins"
var message = "Move close, then click the rock"
var found_iron = false
var found_gold = false
var found_diamond = false
var unlock_label = Label.new()
@onready var player = $"../Player"
@onready var pickaxe_head = $"../Player/PickaxeHandle/PickaxeHead"
@onready var info = $CanvasLayer/Label
@onready var shop = $CanvasLayer/ShopButton
@onready var coin_label = $CanvasLayer/CoinLabel
@onready var shop_label = $CanvasLayer/ShopLabel
func _ready():
	# A dark panel makes the game info easy to read.
	var panel = ColorRect.new()
	panel.position = Vector2(0, 430)
	panel.size = Vector2(1152, 218)
	panel.color = Color("40372e")
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	$CanvasLayer.add_child(panel)
	$CanvasLayer.move_child(panel, 0)
	# Top bar for the coin counter
	var top_bar = ColorRect.new()
	top_bar.size = Vector2(1152, 48)
	top_bar.color = Color("40372e")
	top_bar.mouse_filter = Control.MOUSE_FILTER_IGNORE
	$CanvasLayer.add_child(top_bar)
	$CanvasLayer.move_child(top_bar, 0)
	coin_label.position = Vector2(24, 8)
	coin_label.add_theme_font_size_override("font_size", 28)
	# The latest ore unlock stays in the top bar.
	unlock_label.position = Vector2(400, 8)
	unlock_label.add_theme_font_size_override("font_size", 24)
	unlock_label.add_theme_color_override("font_color", Color("ffdf78"))
	unlock_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	$CanvasLayer.add_child(unlock_label)
	shop_label.position = Vector2(750, 445)
	shop_label.add_theme_font_size_override("font_size", 20)
	info.position = Vector2(24, 440)
	info.add_theme_font_size_override("font_size", 20)
	# Shop button
	shop.position = Vector2(750, 560)
	shop.size = Vector2(370, 50)
	shop.text = "Buy pickaxe"
	shop.add_theme_font_size_override("font_size", 24)
	shop.focus_mode = Control.FOCUS_NONE
	# Signal tutorial: https://www.youtube.com/watch?v=T77UppeZtnk
	# upgrade button
	shop.pressed.connect(upgrade_pickaxe)
	update_info()
func upgrade_pickaxe():
	var price=pickaxe+1
	if pickaxe == 4:
		message = "Your pickaxe is fully upgraded"
	elif pickaxe < 1 or pickaxe > 3 or coins < price:
		message = "Not enough coins - mine more rocks"
	else:
		coins-=price
		pickaxe=pickaxe+1
		damage = pickaxe
		
		if pickaxe == 2:
			pickaxe_name = "Stone"
			pickaxe_head.material.albedo_color = Color("777777")
			next_upgrade = "Iron - 3 coins"
			message = "Stone pickaxe: 2 damage"
		elif pickaxe == 3:
			pickaxe_name = "Iron"
			pickaxe_head.material.albedo_color = Color("c9cdd1")
			next_upgrade = "Diamond - 4 coins"
			message = "Iron pickaxe: 3 damage"
		else:
			pickaxe_name = "Diamond"
			pickaxe_head.material.albedo_color = Color("4bdce8")
			next_upgrade = "Max"
			message = "Diamond pickaxe: 4 damage!"
	update_info()
func update_info():
	coin_label.text = "Coins: " + str(coins)
	info.text = "Pickaxe: " + pickaxe_name + " | Damage: " + str(damage)
	shop.text = "Buy " + next_upgrade
	shop_label.text = "PICKAXE SHOP\nMine rocks to earn coins\n"
	if pickaxe == 1:
		shop_label.text += "Stone: 2 damage, mines Iron"
	elif pickaxe == 2:
		shop_label.text += "Iron: 3 damage, mines Gold"
		unlock_label.text = "You can now mine Iron!"
	elif pickaxe == 3:
		shop_label.text += "Diamond: 4 damage, mines Diamond"
		unlock_label.text = "You can now mine Gold!"
	else:
		shop_label.text += "All upgrades bought"
		unlock_label.text = "You can now mine Diamond!"
		shop.text = "Fully upgraded"
		shop.disabled = true
	info.text += "\n" + message
	info.text += "\nGoal: Orange Iron | Yellow Gold | Blue Diamond"
	info.text += "\nMove: WASD | Click to mine"
	info.text += "\nFound:"
	if found_iron:
		info.text += " Iron"
	if found_gold:
		info.text += " Gold"
	if found_diamond:
		info.text += " Diamond"


func record_ore(ore_name):
	if ore_name == "Iron":
		found_iron = true
	elif ore_name == "Gold":
		found_gold = true
	elif ore_name == "Diamond":
		found_diamond = true
	if found_iron and found_gold and found_diamond:
		message = "YOU WIN! You mined all 3 ores!"
