extends PanelContainer

@onready var label: Label = $MarginContainer/Label
# Set this to "reaper" on Reaper's bubble, and "lostsoul" on Lost Soul's bubble in the Inspector
@export var owner_name: String = "gravesoul" 

var dialogue_lines: Array[Dictionary] = [
	{"speaker": "gravesoul", "text": "what happened"},
	{"speaker": "gravesoul", "text": "all I did was touch the grave and everything went black"},
	{"speaker": "reaper", "text": "you died from a lightning strike after touching the grave"},
	{"speaker": "gravesoul", "text": "oh, does that mean I get to see my grandpa now"},
	{"speaker": "repaer", "text": "yes"},
	{"speaker": "reaper", "text": "ones I find what made you stay attached to earth first then you can go see him."},
	{"speaker": "repaer", "text": "What are you attached to"},
	{"speaker": "gravesoul", "text": ": I am attached to the last thing my grandpa gave me to remember him"},
	{"speaker": "gravesoul", "text": "it is on my body"}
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
