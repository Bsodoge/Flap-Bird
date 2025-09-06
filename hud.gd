extends CanvasLayer

var game_over = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Label.text = "Score: 0"
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(game_over && Input.is_action_just_pressed("play")):
		get_tree().paused = false
		get_tree().reload_current_scene() 
	pass

func update_score(score: int) -> void:
	$Label.text = "Score: " + str(score)

func display_game_over() -> void:
	$GameOver.visible = true


func _on_game_game_over() -> void:
	game_over = true
	pass # Replace with function body.
