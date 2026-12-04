extends PanelContainer

@onready var label: Label = $MarginContainer/Label
# Set this to "reaper" on Reaper's bubble, and "lostsoul" on Lost Soul's bubble in the Inspector
@export var owner_name: String = "townsoul" 

var dialogue_lines: Array[Dictionary] = [
{"speaker": "castlesoul", "text": "why is it so smoky in here"},
{"speaker": "reaper", "text": "hi, you died in a burning building"},
{"speaker": "castlesoul", "text": "aaah who said that"},
{"speaker": "reaper", "text": "I am a reaper here to take you to the afterlife"},
{"speaker": "castlesoul", "text": "oh, well can you help me out I can’t see anything"},
{"speaker": "reaper", "text": "I can help you but I first need to know what is keeping you here"},
{"speaker": "castlesoul", "text": "I am attached to a radio"},
{"speaker": "castlesoul", "text": "I was using it to communicate with the people outside to tell me where I had to go to find the lttle girl"}, 
{"speaker": "castlesoul", "text": "But I lost it on my way back out"},
{"speaker": "reaper", "text": "ok, I can find it, you stay here then I can take you to the afterlife"}
	]

var current_line_index: int = -1 # Start at -1 so the first press goes to 0

func _ready() -> void:
	visible = false

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("interact"):
		advance_dialogue()

func advance_dialogue() -> void:
	current_line_index += 1
	
	if current_line_index < dialogue_lines.size():
		show_dialogue(dialogue_lines[current_line_index])
	else:
		hide_dialogue()

func show_dialogue(line_data: Dictionary) -> void:
	# Only show THIS bubble if this character is the current speaker
	if line_data["speaker"] == owner_name:
		label.text = line_data["text"]
		visible = true
	else:
		visible = false

func hide_dialogue() -> void:
	visible = false
	current_line_index = -1
