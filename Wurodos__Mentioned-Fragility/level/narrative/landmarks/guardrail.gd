extends Interactable

@export var vandalised_sprite : Texture2D
@export_multiline var new_dialogue : String

func on_item_use():
	$Sprite.texture = vandalised_sprite
	dialogue = new_dialogue
