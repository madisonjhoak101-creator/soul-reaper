extends PanelContainer

@onready var label: Label = $MarginContainer/Label
# Set this to "reaper" on Reaper's bubble, and "lostsoul" on Lost Soul's bubble in the Inspector
@export var owner_name: String = "townsoul" 

var dialogue_lines: Array[Dictionary] = [
{"speaker": "forestsoul", "text": ": They woke up to find that they can see their body laying down"},
{"speaker": "forestsoul", "text": "why can I see myself sleeping, what happened to me"},
{"speaker": "repaer", "text": "you died last night when a branch hit you"},
{"speaker": "forestsoul", "text": "who are you and how do you know how I died"},
{"speaker": "repaer", "text": "I am a reaper and I’m here to take you to the afterlife"},
{"speaker": "forestsoul", "text": "reaper, afterlife what happened"},
{"speaker": "repaer", "text": "there was a really bad storm last night and lighting hit a tree and a branch hit you and killed you"},
{"speaker": "reaper", "text": "so you are dead and I am here to take you to the afterlife"},
{"speaker": "reaper", "text": "are you ready to go"},
{"speaker": "forestsoul", "text": "yeah I am ready to leave"},
{"speaker": "reaper", "text": "what are you attached to so you are able to leave"},
{"speaker": "forestsoul", "text": "I am attached to a necklace I don't remember where it is"}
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
