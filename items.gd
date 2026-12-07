extends Area2D


# Called when the node enters the scene tree for the first time.
func _on_area_entered(area: Area2D) -> void:
	if area.is_in_groiup("player_hitbox"):
		hide()
		$CollisionShape2D.set_deferred("disabled", true)
