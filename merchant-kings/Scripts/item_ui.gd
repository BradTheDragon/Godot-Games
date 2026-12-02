extends Control

var stored = {}
var is_upgrade: bool
@onready var name_label : Label = self.get_node("VBoxContainer/Name")
@onready var panel : Panel = self.get_node("VBoxContainer/Name/Panel")
@onready var description : Label = self.get_node("VBoxContainer/Description")
@onready var image_rect : TextureRect = self.get_node("VBoxContainer/TextureRect")
@onready var use_button : Button = self.get_node("MarginContainer/Button")

@onready var game_manager = get_node("/root/GameManager")

var red_color = Color(0.557, 0.235, 0.232)
var blue_color = Color(0.194, 0.314, 0.432, 1.0)
var grey_color = Color(0.302, 0.302, 0.302)

func update():
	for connection in use_button.pressed.get_connections():
		use_button.pressed.disconnect(connection["callable"])
	name_label.text = stored["name"]
	description.text = stored["description"]
	use_button.pressed.connect(game_manager.use_item.bind(stored))
	var new_stylebox = panel.get_theme_stylebox("panel").duplicate()
	if is_upgrade:
		use_button.visible = false
		if stored["isdone"] != null:
			new_stylebox.bg_color = red_color
		else:
			new_stylebox.bg_color = blue_color
		panel.add_theme_stylebox_override("panel", new_stylebox)
	else:
		use_button.visible = true
		new_stylebox.bg_color = grey_color
		panel.add_theme_stylebox_override("panel", new_stylebox)
