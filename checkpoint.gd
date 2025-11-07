extends Area2D

signal reached # Signal used for local animations/effects (and for the connection below)

func _ready() -> void:
	# Add the Area2D to a group so the player script (or other scripts) can recognize it.
	add_to_group("Checkpoint") 
	# These are usually the default settings for Area2D, but it doesn't hurt to include them.
	monitoring = true 
	monitorable = true
	
	# Connect the signal from the code, ensuring the function is called when the player touches it.
	if not body_entered.is_connected(Callable(self, "_on_body_entered")):
		body_entered.connect(Callable(self, "_on_body_entered"))


# Called when something enters the area
func _on_body_entered(body: Node) -> void:
	# Check if the body that entered is the Player (assuming your Player node is in the 'Player' group)
	if body.is_in_group("Player"):
		emit_signal("reached")

		# 🔹 Notify GameManager that checkpoint is reached
		# NOTE: GameManager must be set as an AutoLoad for this path to work
		var game_manager = get_node_or_null("/root/GameManager")
		if game_manager:
			# This function checks the win condition (all fish collected + hut reached)
			game_manager.on_checkpoint_reached() 

		# Optional: play sound or animation for feedback
		if has_node("AudioStreamPlayer2D"):
			$AudioStreamPlayer2D.play()
		
		if has_node("AnimatedSprite2D"):
			$AnimatedSprite2D.play("Activated")
