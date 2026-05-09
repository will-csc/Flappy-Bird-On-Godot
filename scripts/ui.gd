extends CanvasLayer

class_name UI

@onready var game_over_box: VBoxContainer = $MarginContainer/GameOverBox
@onready var point_label: Label = $MarginContainer/PointLabel

func _ready():
	point_label.text = "%d" % 0
	
func on_game_over():
	game_over_box.visible = true

func _on_button_pressed() -> void:
	get_tree().reload_current_scene()

func update_points(points: int):
	point_label.text = "%d" % points
