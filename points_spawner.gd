extends Marker2D

@onready var points_spawner: Marker2D = $"."

@export var scene_to_spawn: PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _on_points_timer_timeout() -> void:
	pass # Replace with function body.

func spawn_points():
	
	var points = scene_to_spawn.instantiate()
	points.global_position = points_spawner.global_position
	get_parent().add_child(points)
	
	var screen: Rect2 = get_viewport_rect()
	
	position.y = randf_range(screen.position.y,screen.end.y)
