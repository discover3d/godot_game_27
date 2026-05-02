extends Control

class_name DialBox

signal on_end_dialogue

var is_typing = false

var alltext : Array[String]
var batch_id = 0
var batch_n = 0

var lastchar = 0

var delay = 0.03
var lapsed = 0

var is_color_at_end = false

func _process(delta : float) -> void:
	if is_typing:
		if lastchar > 1 and Input.is_action_just_pressed("interact"):
			is_typing = false
			$Text.text = alltext[batch_id]
			return
		
		lapsed += delta
		if lapsed >= delay:
			lapsed -= delay
			lastchar += 1
			
			# color at end
			if alltext[batch_id].substr(lastchar, 1) == '[':
				is_color_at_end = true
				while alltext[batch_id].substr(lastchar, 1) != ']':
					if alltext[batch_id].substr(lastchar, 1) == '/':
						is_color_at_end = false
					lastchar += 1
				lastchar += 1
			
			var bb_text = alltext[batch_id].substr(0, lastchar)
			if is_color_at_end:
				bb_text += "[/color]"
			
			$Text.text = bb_text
			if lastchar > alltext[batch_id].length():
				is_typing = false
	elif lastchar > 1 and Input.is_action_just_pressed("interact"):
		batch_id += 1
		lastchar = 1
		if batch_id == batch_n:
			visible = false
			on_end_dialogue.emit()
		else:
			is_typing = true
		



func show_self(text : String) -> void:
	visible = true
	is_typing = true
	is_color_at_end = false
	lastchar = 1
	batch_id = 0
	
	var lines_left = 3
	batch_n = 0
	alltext.clear()
	alltext.append("")
	for line : String in text.split("\n"):
		alltext[batch_n] += line + "\n"
		lines_left -= 1
		if lines_left == 0:
			lines_left = 3
			batch_n = batch_n + 1
			alltext.append("")
	if lines_left < 3:
		batch_n = batch_n + 1
		alltext.append("")
	$Text.text = alltext[0].substr(0, 1)
