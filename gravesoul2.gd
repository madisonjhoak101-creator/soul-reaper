extends PanelContainer

@onready var label: Label = $MarginContainer/Label
# Set this to "reaper" on Reaper's bubble, and "lostsoul" on Lost Soul's bubble in the Inspector
@export var owner_name: String = "gravesoul2" 
var dialogue_completed: bool = false
var dialogue_lines: Array[Dictionary] = [
	{"speaker": "gravesoul", "text": "what happened"},
	{"speaker": "gravesoul", "text": "all I did was touch the grave and everything went black"},
	{"speaker": "reaper", "text": "you died from a lightning strike after touching the grave"},
	{"speaker": "gravesoul", "text": "oh, does that mean I get to see my grandpa now"},
	{"speaker": "repaer", "text": "yes"},
	{"speaker": "reaper", "text": "ones I find what made you stay attached to earth first then you can go see him."},
	{"speaker": "repaer", "text": "What are you attached to"},
	{"speaker": "gravesoul", "text": "I am attached to the last thing my grandpa gave me to remember him"},
	{"speaker": "gravesoul", "text": "it is on my body"},
	{"speaker": "gravesoul2", "text": "HELLO CAN ANYONE HERE ME"},
	{"speaker": "reaper", "text": "hi why are you calling out"},
	{"speaker": "gravesoul2", "text": "I am stuck in a grave and need someone to get me out"},
	{"speaker": "reaper", "text": "you are dead, so you are no longer stuck"},
	{"speaker": "gravesoul2", "text": "what, I can't be dead. What happened"},
	{"speaker": "reaper", "text": "you were walking to your loved one’s grave when you fell into a open grave and where stuck you called out for hours"}, 
	{"speaker": "reaper", "text": "but no one came, and you died from hunger"},
	{"speaker": "gravesoul2", "text": " so, what happens now"},
	{"speaker": "reaper", "text": "now I can take you to the afterlife once I know what is keeping you here still"},
	{"speaker": "gravesoul2", "text": "I am attached to a book I had brought to read to my loved one"},
	{"speaker": "gravesoul2", "text": "it should still be in the grave I fell into"}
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
