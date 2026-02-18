extends Node2D

@export var electron_scene: PackedScene
var score


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:	
	pass

func _on_timer_timeout() -> void:
	var elec = electron_scene.instantiate()

	# Choose a random location on Path2D.
	var mob_spawn_location = $Area2D/Path2D/PathFollow2D
	mob_spawn_location.progress_ratio = 0

	# Set the mob's position to the random location.
	elec.position = mob_spawn_location.position
	elec.follow=mob_spawn_location

	# Set the mob's direction perpendicular to the path direction.
	#var direction = mob_spawn_location.rotation + PI / 2

	# Add some randomness to the direction.
	#direction += randf_range(-PI / 4, PI / 4)
	#elec.rotation = direction

	# Choose the velocity for the mob.
	#var velocity = Vector2(randf_range(150.0, 250.0), 0.0)
	#elec.linear_velocity = velocity.rotated(direction)

	# Spawn the mob by adding it to the Main scene.
	add_child(elec)
