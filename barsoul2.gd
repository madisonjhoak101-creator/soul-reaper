extends PanelContainer

@onready var label: Label = $MarginContainer/Label
# Set this to "reaper" on Reaper's bubble, and "lostsoul" on Lost Soul's bubble in the Inspector
@export var owner_name: String = "barsoul2" 
var dialogue_completed: bool = false
var dialogue_lines: Array[Dictionary] = [
	{"speaker": "barsoul", "text": "mmmmmmmm beeerrrrrrr"},
	{"speaker": "reaper", "text": "easy john come on you need to go"},
	{"speaker": "barsoul", "text": "nooo NOOOO I’m not going, not until I have one more drink"},
	{"speaker": "reaper", "text": "john we all know how this is going to go"},
	{"speaker": "reaper", "text": "your gonna say that then you’re going to be 56 drinks in and you gonna be like that dead body behind the table"}, 
	{"speaker": "reaper", "text": "there is already enough flies in here as is"},
	{"speaker": "barsoul", "text": "no I promise please, just that bottle on the counter there please, I need it"},
	{"speaker": "reaper", "text": "alright come on we are going now, no more arguing"},
	{"speaker": "barsoul", "text": "alright fine fine"},
	{"speaker": "barsoul2", "text": "why do I feel so bad"},
	{"speaker": "reaper", "text": "your drink was poisoned and you drank it"},
	{"speaker": "barsoul2", "text": "what I told my friend to watch my drink when I went to the bathroom"},
	{"speaker": "reaper", "text": "well while you were gone someone put poison in your drink"},
	{"speaker": "reaper", "text": "that is why you felt bad and went outside"},
	{"speaker": "barsoul2", "text": "so, what are you doing here"},
	{"speaker": "reaper", "text": "I am here to take you to the afterlife are you ready to go"},
	{"speaker": "barsoul2", "text": "do my friends know what happened to me"},
	{"speaker": "reaper", "text": "not at the moment"},
	{"speaker": "reaper", "text": "but when your body is inspected"},
	{"speaker": "reaper", "text": "they will find out when the results come back on how you died"},
	{"speaker": "barsoul2", "text": "ok, well as long as they find out then I’m ready."},
	{"speaker": "barsoul2", "text": "What do I have to do to leave with you"},
	{"speaker": "reaper", "text": "what are you attached to"},
	{"speaker": "reaper", "text": "you have to be attached to something that made you stay"},
	{"speaker": "barsoul2", "text": ": I am attached to a ring my boyfriend gave me it should still be here somewhere"}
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
