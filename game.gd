extends Node

@export var pipes: PackedScene
@export var min_height: int = 300
@export var max_height: int = 700
@export var score: int = 0


signal game_over

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$SpawnTimer.start()
	_create_pipes()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:

	pass

func _create_pipes() -> void:
	var instansiated_pipes = pipes.instantiate()
	var rng = RandomNumberGenerator.new()
	instansiated_pipes.get_node("score").body_entered.connect(_on_body_entered)
	instansiated_pipes.position = $SpawnPoint.position
	instansiated_pipes.position += Vector2(0, rng.randf_range(min_height, max_height))
	add_child(instansiated_pipes)
	pass

func _on_rigid_body_2d_body_entered(body: Node) -> void:
	if body.is_in_group("pipe") || body.is_in_group("ground"):
		$HUD.display_game_over()
		game_over.emit()
		get_tree().paused = true
		get_viewport().set_input_as_handled()
	pass # Replace with function body.


func _on_spawn_timer_timeout() -> void:
	_create_pipes()
	pass # Replace with function body.

func _on_area_2d_body_entered(body: Node2D) -> void:
	body.queue_free()
	pass # Replace with function body.

func _on_body_entered(body: Node2D) -> void:
	if(body.is_in_group("player")):
		score += 1
		$HUD.update_score(score)
	pass
