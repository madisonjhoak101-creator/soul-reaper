extends PanelContainer
var dialogue_completed: bool = false
@onready var label: Label = $MarginContainer/Label
# Set this to "reaper" on Reaper's bubble, and "lostsoul" on Lost Soul's bubble in the Inspector
@export var owner_name: String = "riversoul" 

var dialogue_lines: Array[Dictionary] = [
{"speaker": "reaper", "text": "you are free now"},
{"speaker": "riversoul", "text": "thanks for your help"}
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
		dialogue_completed = true
		get_parent().queue_free()

func show_dialogue(line_data: Dictionary) -> void:
	if dialogue_completed == false: 
	# Only show THIS bubble if this character is the current speaker
		if line_data["speaker"] == owner_name:
			label.text = line_data["text"]
			visible = true
		else:
			visible = false

func hide_dialogue() -> void:
	visible = false
	current_line_index = -1
