extends TextureButton

var time:float = 0.0

func _ready():
	pass

func _process(delta):
	time += delta
	
	if self.has_focus():	
		$Corner.material.set_shader_parameter("isSelected", true)
		$Corner.material.set_shader_parameter("progress", time)
		$Mask/Grid.material.set_shader_parameter("progress", time)
		$Mask/Grid.visible = true
	else:
		$Corner.material.set_shader_parameter("isSelected", false)
		$Mask/Grid.visible = false
