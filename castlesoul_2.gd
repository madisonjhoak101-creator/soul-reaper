extends PanelContainer

@onready var label: Label = $MarginContainer/Label
# Set this to "reaper" on Reaper's bubble, and "lostsoul" on Lost Soul's bubble in the Inspector
@export var owner_name: String = "castlesoul" 
var dialogue_completed: bool = false
var dialogue_lines: Array[Dictionary] = [
{"speaker": "reaper", "text": "Hey, are you ok?"},
	{"speaker": "ruinsoul", "text": "I just miss them so much."},
	{"speaker": "ruinsoul", "text": "why me why did I have to die in that fire that night"},
	{"speaker": "ruinsoul", "text": "I feel so alone...."},
	{"speaker": "reaper", "text": "Hey I know it's hard"},
	{"speaker": "reaper", "text": "but you have to push through"},
	{"speaker": "reaper", "text": "I’m here now and you'll be reunited with them eventually"}, 
	{"speaker": "reaper", "text": "now let’s get you unbind from that painting and let’s get out of here"},
	{"speaker": "reaper", "text": "ok?"},
	{"speaker": "ruinsoul", "text": "NO NO I can’t leave I just can’t......let me stay please"},
	{"speaker": "reaper", "text": "holding onto the past will only hurt you more and make it worse"},
	{"speaker": "reaper", "text": "focus on the now"},
	{"speaker": "reaper", "text": "here let’s get you some where better than this bitter moment hm?"},
	{"speaker": "ruinsoul", "text": "I....I...I guess your right"},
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
