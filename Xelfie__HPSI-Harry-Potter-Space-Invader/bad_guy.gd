extends Area2D

signal player_died

var speed_x : float = 30.0
var speed_y : float = 0.5
var start_y = 0.0  # Store the initial position
var amplitude = 10.0  # How much it moves up/down

func _ready() -> void:
	randomize()  # Ensure randomness on each run
	start_y = position.y  # Save the starting position
	amplitude = randi_range(2, 50)
	speed_x = randi_range(20,90)
	#speed_y = randi_range(0.5,1)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float):
	var randomAmplitude = randi_range(8,10)
	position.x += speed_x * delta
	position.y = start_y + sin(Time.get_ticks_msec() * 0.005 * speed_y) * amplitude

func on_body_entered(body):
	if body.is_in_group("player"):
		body.unalive()
		queue_free()
