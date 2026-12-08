extends Area2D
var entered = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if entered == true:
		var tree = get_tree()
		var credit = load("res://credits.tscn").instantiate()
		tree.change_scene_to_node(credit)

func _on_body_entered(body: Node2D) -> void:
	entered = true


func _on_body_exited(body: Node2D) -> void:
	entered = false


func close_dialogue() -> void:
	pass # Replace with function body.
