extends RigidBody2D

var jump_boost = Vector2(0, 500);
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("jump"):
		linear_velocity -= jump_boost
		pass
	pass
