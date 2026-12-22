extends Marker2D

@onready var health_spawner: Marker2D = $"."

@export var scene_to_spawn : PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
	
func spawn_one_health():
	
	var health_token = scene_to_spawn.instantiate()
	
	health_token.global_position = health_spawner.global_position
	get_parent().add_child(health_token)
	
	var screen: Rect2 = get_viewport_rect()
	
	position.y = randf_range(screen.position.y,screen.end.y)


func _on_health_spawner_timeout() -> void:
	spawn_one_health()
	
