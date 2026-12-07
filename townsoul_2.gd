extends CharacterBody2D

@export var follow_speed: float = 120.0
@export var stopping_distance: float = 36.0

var should_follow: bool = false
@onready var player: Node2D = get_tree().get_first_node_in_group("player")

func start_following() -> void:
	should_follow = true

func _physics_process(_delta: float) -> void:
	if not should_follow or player == null:
		return

	var to_player: Vector2 = player.global_position - global_position
	if to_player.length() > stopping_distance:
		velocity = to_player.normalized() * follow_speed
		move_and_slide()
	else:
		velocity = Vector2.ZERO

# Connect your dialogue's finished signal to this function:
func _on_dialogue_finished() -> void:
	start_following()

func vanish() -> void:
	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 0.0, 1.0)
	await tween.finished
	hide()
	$CollisionShape2D.set_deferred("disabled", true)
	#queue_free()
