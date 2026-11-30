extends Button

@onready var label: Label = $"../Label"

func _on_pressed() -> void:
	get_tree().change_scene_to_file("res://menu.tscn")


func _on_right_boarder_body_entered(body: Node2D) -> void:
	visible = true
	label.visible = true
	label.text = "Starting Speed: 6000px/s\nFinal Speed: " + str(body.SPEED) + "px/s"


func _on_left_boarder_body_entered(body: Node2D) -> void:
	visible = true
	label.visible = true
	label.text = "Starting Speed: 6000\nFinal Speed: " + str(body.SPEED)
