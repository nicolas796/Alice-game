extends Node2D

@onready var bird = $Bird
@onready var pipe_spawner = $PipeSpawner
@onready var score_label = $UI/ScoreLabel
@onready var game_over_label = $UI/GameOverLabel

var score: int = 0
var game_over: bool = false

func _ready() -> void:
	randomize()
	score_label.text = "Score: 0"
	game_over_label.visible = false
	bird.died.connect(_on_bird_died)

func _process(_delta: float) -> void:
	if game_over and Input.is_action_just_pressed("flap"):
		get_tree().reload_current_scene()

func add_score() -> void:
	if game_over:
		return
	score += 1
	score_label.text = "Score: %d" % score

func _on_bird_died() -> void:
	game_over = true
	pipe_spawner.stop()
	game_over_label.visible = true
	game_over_label.text = "Game Over\nPress Space/Click to Restart"
