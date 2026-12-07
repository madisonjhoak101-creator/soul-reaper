extends Node2D

@export var player: Node2D
@export var spawn_positions: Array [Node2D]
@export var reaper_dialogue_box: PanelContainer
@export var town_soul: CharacterBody2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if reaper_dialogue_box != null and town_soul != null:
		if reaper_dialogue_box.has_signal("dialogue_finished"):
			reaper_dialogue_box.dialogue_finished.connect(town_soul.vanish)
		else:
			push_error("the assigned reaper_dialogue_box is missing the dialogue script!")
	else:
		push_warning("missing town_soul or reaper_dialogue_box assignment in Inspector!")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func put_player_at_spawn_id(id:int):
	player.global_position = spawn_positions[0].global_position


func _on_area_2d_2_area_entered(area: Area2D) -> void:
	pass # Replace with function body.


func _on_area_2d_3_body_entered(body: Node2D) -> void:
	pass # Replace with function body.


func vanish() -> void:
	pass # Replace with function body.


func _on_area_2d_4_area_entered(area: Area2D) -> void:
	pass # Replace with function body.


func _on_area_2d_3_area_entered(area: Area2D) -> void:
	pass # Replace with function body.
