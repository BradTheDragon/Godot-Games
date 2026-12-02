extends Control

var stored : Dictionary
var is_upgrade : bool
var sold : bool = false
@onready var name_label : Label = self.get_node("Control/VBoxContainer/Name")
@onready var panel : Panel = self.get_node("Control/VBoxContainer/Name/Panel")
@onready var description : Label = self.get_node("Control/VBoxContainer/Description")
@onready var image_rect : TextureRect = self.get_node("Control/VBoxContainer/TextureRect")
@onready var buy_button : Button = self.get_node("Control/MarginContainer/Button")
@onready var forsale_menu : Control = self.get_node("Control")
@onready var sold_label : Label = self.get_node("Label")

@onready var game_manager = get_node("/root/GameManager")

var red_color = Color(0.557, 0.235, 0.232)
var blue_color = Color(0.194, 0.314, 0.432, 1.0)
var grey_color = Color(0.302, 0.302, 0.302)

func _ready() -> void:
	buy_button.pressed.connect(buy)

func set_sold(is_sold: bool):
	if is_sold:
		forsale_menu.visible = false
		sold_label.visible = true
	else:
		forsale_menu.visible = true
		sold_label.visible = false
	sold = is_sold
	
func update():
	name_label.text = stored["name"]
	description.text = stored["description"]
	buy_button.text = "$" + str(int(stored["price"]))
	var new_stylebox = panel.get_theme_stylebox("panel").duplicate()
	if is_upgrade:
		if stored["isdone"] == false:
			new_stylebox.bg_color = red_color
		elif stored["isdone"] == null:
			new_stylebox.bg_color = blue_color
		panel.add_theme_stylebox_override("panel", new_stylebox)
	else:
		new_stylebox.bg_color = grey_color
		panel.add_theme_stylebox_override("panel", new_stylebox)
	
	
func buy():
	if game_manager.credits >= stored["price"]:
		if is_upgrade:
			game_manager.upgrades.append(stored.duplicate())
		else:
			game_manager.items.append(stored.duplicate())
		game_manager.credits -= stored["price"]
		set_sold(true)
