extends PanelContainer

@onready var label: Label = $MarginContainer/Label
# Set this to "reaper" on Reaper's bubble, and "lostsoul" on Lost Soul's bubble in the Inspector
@export var owner_name: String = "townsoul" 

var dialogue_lines: Array[Dictionary] = [
	{"speaker": "townsoul", "text": "what happened my head hurts so much."},
	{"speaker": "reaper", "text": "you died in a car accident."},
	{"speaker": "townsoul", "text": "who are you."},
	{"speaker": "reaper", "text": "I am a reaper here to take you to the afterlife."},
	{"speaker": "townsoul", "text": "the afterlife I can’t leave"},
	{"speaker": "townsoul", "text": "I can't be dead:"}, 
	{"speaker": "townsoul", "text": "I have to get home and take care of my grandpa."},
	{"speaker": "reaper", "text": "your grandpa will be fine you are dead and can't stay here."},
	{"speaker": "townsoul", "text": "if I don't go back then no one will take care of him"},
	{"speaker": "townsoul", "text": "I am the only one that takes care of him."},
	{"speaker": "reaper", "text": "if I can find someone to take care of him then will you leave."},
	{"speaker": "townsoul", "text": "yeah if he is left with someone to take care of him then I can leave in peace."},
	{"speaker": "reaper", "text": "where is your grandpa so I can take you to him and you can see that he will be fine."},
	{"speaker": "townsoul", "text": "he is still at home I was on my way to see him, he lives in the blue house."},
	{"speaker": "reaper", "text": "oof, great another drunk driving victim"},
	{"speaker": "reaper", "text": "poor soul, I hope those souls I found at the bar had nothing to do with this"}, 
	{"speaker": "reaper", "text": "hey buddy can you hear me?"},
	{"speaker": "townsoul2", "text": "(has headphones on and unable to hear)"},
	{"speaker": "reaper", "text": "(takes headphones)"},
	{"speaker": "townsoul2", "text": "OH for gods sake"},
	{"speaker": "townsol2", "text": "WOAH WHAT THE HECK, those are my favorite headphones"},
	{"speaker": "reaper", "text": "yeah well I’ve been yelling at you for the past couple minutes"}, 
	{"speaker": "reaper", "text": "and there were probably the reason why you got hit"},
	{"speaker": "townsoul2", "text": "(looks down in shame)"},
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
	if owner_name == "townsoul2":
		var ghost = get_tree().current_scene.find_child("townsoul2")
		if ghost != null:
			ghost.start_following()

func end_dialogue() -> void: # (or whatever your closing function/if-statement is)
	hide() # hides the dialogue box
	$"../Townsoul2".start_following() # adjust path to match your Scene tree!
