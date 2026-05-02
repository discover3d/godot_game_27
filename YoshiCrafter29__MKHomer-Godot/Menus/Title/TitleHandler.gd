extends Control


var crochet:float = 0
var selected:bool = false

# Called when the node enters the scene tree for the first time.
func _ready():
	crochet = 60.0 / $Music.stream.bpm


func select():
	selected = true
	$SelectSFX.play()
	
func goToMenu():
	print("Done")
	selected = false
	get_tree().change_scene_to_file("res://Menus/Title/title.tscn")
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	var time = 1.0 - fmod($Music.get_playback_position() / crochet, 1.0)
	var lerpedScale = lerp(1.25, 1.0, time)
	
	$PressEnter_Bump.scale = Vector2(lerpedScale, lerpedScale)
	$PressEnter_Bump.modulate = Color(1.0, 1.0, 1.0, time)
	
	if (Input.is_action_just_pressed("ui_accept") and not selected):
		select()
	if selected:
		$Music.volume_db = lerp($Music.volume_db, -72.0, delta * 0.5)
		if not $SelectSFX.playing:
			goToMenu()
