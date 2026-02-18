extends Node2D

var follow : PathFollow2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	follow.progress_ratio=0
	self.position=follow.position

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:	
	follow.progress_ratio+=0.1
	self.position=follow.position
	if follow.progress_ratio>1:
		queue_free()
