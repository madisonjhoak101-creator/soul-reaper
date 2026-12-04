extends PanelContainer

@onready var label: Label = $MarginContainer/Label
# Set this to "reaper" on Reaper's bubble, and "lostsoul" on Lost Soul's bubble in the Inspector
@export var owner_name: String = "townsoul" 

var dialogue_lines: Array[Dictionary] = [
	{"speaker": "reaper", "text": "oof"},
	{"speaekr": "reaper", "text": "great another drunk driving victim"},
	{"spaeker": "reaper", "text": "poor soul"},
	{"speaker": "repaer", "text": "I hope those souls I found at the bar had nothing to do with this"}, 
	{"speaker": "reaper", "text": "hey buddy can you hear me?"},
	{"speaker": "townsoul", "text": "OH for gods sake"},
	{"speaker": "townsoul", "text": "WOAH WHAT THE HECK, those were my favorite headphones"},
	{"speaker": "reaper", "text": "yeah well I’ve been yelling at you for the past couple minutes"},
	{"speaker": "reaper", "text": "and there were probably the reason why you got hit"},
	{"speaker": "reaper", "text": "well, you seem fine now come on let’s get you out of here"}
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
