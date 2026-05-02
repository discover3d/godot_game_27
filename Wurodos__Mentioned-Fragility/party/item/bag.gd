extends TextureButton

func _pressed() -> void:
	$ItemRow.visible = not $ItemRow.visible
