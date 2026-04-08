extends Area2D

var passed: bool = false

func _on_area_entered(area: Area2D) -> void:
	if passed:
		return
	if area.is_in_group("bird_sensor"):
		passed = true
		get_tree().current_scene.add_score()
