extends Area2D

class_name Interactable

@export_multiline var dialogue : String
@export var required_item : String

func show_dialogue():
	get_parent().dialbox.show_self(dialogue)

func use_item(item: Item):
	if item.unique_name == required_item:
		on_item_use()

func on_item_use():
	print("item used successfully")
