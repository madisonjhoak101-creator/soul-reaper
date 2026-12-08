extends PanelContainer

@onready var label: Label = $MarginContainer/Label
# Set this to "reaper" on Reaper's bubble, and "lostsoul" on Lost Soul's bubble in the Inspector
@export var owner_name: String = "swampsoul2" 
var dialogue_completed: bool = false
var dialogue_lines: Array[Dictionary] = [
	{"speaker": "reaper", "text": "Hey old man are you lost out here or something"},
	{"speaker": "swampsoul", "text": "NO DADGUMIT I’m trying to find this stupid creature has been eating all my fish!!!!!!!"},
	{"speaker": "reaper", "text": "what did it look like old man"},
	{"speaker": "swampsoul", "text": "OH HO IT WAS THE BIGGEST OYSTER YOUVE EVER SEEN YOU WOULDNT BELEIVE IT"},
	{"speaker": "reaper", "text": "an oyster.... how strange... A giant one at that"},
	{"speaker": "swampsoul", "text": "You should have seen it and I aint going with you nowhere until I get this darn gum thing missy"},
	{"speaker": "swampsoul", "text": "OOOOOO DOGGY THIS IS THE BEST DAY OF MY LIFE YOU CAN TAKE ME ANYWHERE MS REAPER'"},
	{"speaker": "reaper", "text": "Oh wow I just talked to an old man here, he never mentioned someone helping him though......"},
	{"speaker": "swampsoul2", "text": "That bastard I fell in the water and he knew I couldn’t swim"},
	{"speaker": "reaper", "text": "woah now calm down there"},
	{"speaker": "swampsoul2", "text": "HE WAS SO FOCUSED ON THAT STUPID MONSTER HE DIDNT CARE"},
	{"speaker": "swampsoul2", "text": "now I’m stuck here because of his stupid hook on my hat that I can’t get off"},
	{"speaker": "swampsoul2", "text": "(tries to touch it and gets burned)"},
	{"speaker": "swampsoul2", "text": "OW!!!"},
	{"speaker": "reaper", "text": "here let me help you with that and I’ll get you out of this watery abyss"}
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
