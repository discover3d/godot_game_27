extends Sprite2D

@export var speed = 100
@export var camera_node : Camera2D

var is_camera_following_right = false
var is_camera_following_left = false

var block_left = false
var block_right = false
var in_dialogue = false

var perceived : Interactable

func _process(delta: float) -> void:
	if not block_left and not in_dialogue and Input.is_action_pressed("left"):
		flip_h = true
		position.x -= speed*delta
		if is_camera_following_left:
			camera_node.position.x -= speed * delta
	elif not block_right and not in_dialogue and Input.is_action_pressed("right"):
		flip_h = false
		position.x += speed*delta
		if is_camera_following_right:
			camera_node.position.x += speed * delta
	if Input.is_action_just_pressed("interact") and not in_dialogue:
		if perceived != null:
			perceived.show_dialogue()
			in_dialogue = true


func _on_area_entered(area: Area2D) -> void:
	match(area.get_groups()[0]):
		"PushRight":
			is_camera_following_right = true
		"PushLeft":
			is_camera_following_left = true
		"BlockLeft":
			block_left = true
		"BlockRight":
			block_right = true
		"Interactable":
			perceived = area
		
func _on_area_exited(area: Area2D) -> void:
	match(area.get_groups()[0]):
		"PushRight":
			is_camera_following_right = false
		"PushLeft":
			is_camera_following_left = false
		"BlockLeft":
			block_left = false
		"BlockRight":
			block_right = false
		"Interactable":
			perceived = null

func _exited_dialogue() -> void:
	in_dialogue = false

func _mobilise() -> void:
	block_left = false
	block_right = false
