extends TextureRect

class_name Item

@export var unique_name : String
@export var one_time_use : bool

var is_dragged = false
var parent : Node
var start_pos : Vector2
var current : Interactable = null

func _ready() -> void:
	parent = get_parent()
	start_pos = position
	
func _process(delta: float) -> void:
	if is_dragged: 
		global_position = get_global_mouse_position() - Vector2(128, 128)

func _on_button_down() -> void:
	is_dragged = true

func _on_button_up() -> void:
	position = start_pos
	is_dragged = false
	if current != null:
		current.use_item(self)
		if one_time_use:
			queue_free()

func _on_area_enter(area : Area2D) -> void:
	if area.get_groups()[0] == "Interactable":
		$UseTip.visible = true
		current = area
		

func _on_area_exit(area : Area2D) -> void:
	if area.get_groups()[0] == "Interactable":
		$UseTip.visible = false
		current = null
