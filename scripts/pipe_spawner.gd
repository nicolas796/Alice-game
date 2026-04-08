extends Node2D

@export var pipe_scene: PackedScene
@export var spawn_interval: float = 1.5
@export var min_y: float = 180.0
@export var max_y: float = 420.0
@export var spawn_x: float = 980.0

var timer: float = 0.0
var running: bool = true

func _process(delta: float) -> void:
	if !running:
		return
	timer += delta
	if timer >= spawn_interval:
		timer = 0.0
		spawn_pipe()

func spawn_pipe() -> void:
	if pipe_scene == null:
		return
	var p = pipe_scene.instantiate()
	p.position = Vector2(spawn_x, randf_range(min_y, max_y))
	get_tree().current_scene.add_child(p)

func stop() -> void:
	running = false
