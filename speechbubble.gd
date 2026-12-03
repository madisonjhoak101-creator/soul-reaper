extends PanelContainer

@onready var label: Label = $MarginContainer/Label
# Set this to "reaper" on Reaper's bubble, and "lostsoul" on Lost Soul's bubble in the Inspector
@export var owner_name: String = "lostsoul" 

var dialogue_lines: Array[Dictionary] = [
	{"speaker": "lostsoul", "text": "what happened my head hurts so much."},
	{"speaker": "reaper", "text": "you died in a car accident."},
	{"speaker": "lostsoul", "text": "who are you."},
	{"speaker": "reaper", "text": "I am a reaper here to take you to the afterlife."},
	{"speaker": "lostsoul", "text": "the afterlife I can’t leave"},
	{"speaker": "lostsoul", "text": "I can't be dead:"}, 
	{"speaker": "lostsoul", "text": "I have to get home and take care of my grandpa."},
	{"speaker": "reaper", "text": "your grandpa will be fine you are dead and can't stay here."},
	{"speaker": "lostsoul", "text": "if I don't go back then no one will take care of him"},
	{"speaker": "lostsoul", "text": "I am the only one that takes care of him."},
	{"speaker": "reaper", "text": "if I can find someone to take care of him then will you leave."},
	{"speaker": "lostsoul", "text": "yeah if he is left with someone to take care of him then I can leave in peace."},
	{"speaker": "reaper", "text": "where is your grandpa so I can take you to him and you can see that he will be fine."},
	{"speaker": "lostsoul", "text": "he is still at home I was on my way to see him, he lives in the blue house."},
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
