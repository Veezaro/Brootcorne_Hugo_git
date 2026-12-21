extends Marker2D

@onready var small_meteor_spawner: Marker2D = $"."

@export var scene_to_spawn: PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_spawn_timer_timeout() -> void:
	spawn_three_meteors()
	pass # Replace with function body.

func spawn_three_meteors():
	for i in range(3):
		var small_meteor = scene_to_spawn.instantiate()
	
		small_meteor.global_position = small_meteor_spawner.global_position
		get_parent().add_child(small_meteor)
	
		var screen: Rect2 = get_viewport_rect()
	
		small_meteor.position.x = randf_range(screen.position.x,screen.end.x)
