extends Area2D
class_name Character

@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var sprite_2d: Sprite2D = $Sprite2D

#Signals

signal on_collision_entered(instanceID :int)

#Parameters

@export var speed: float = 500.0
@export var margin: float = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	#Movements
	
	if Input.is_action_pressed("MovementRight"):
		position.x += speed * delta
	if Input.is_action_pressed("MovementLeft"):
		position.x -= speed * delta
	if Input.is_action_pressed("MovementUp"):
		position.y -= speed * delta
	if Input.is_action_pressed("MovementDown"):
		position.y += speed * delta
	
	#ScreenLimit
	
	var screen: Rect2 = get_viewport_rect()
	
	position.x = clampf(position.x, screen.position.x + margin,screen.end.x - margin)
	position.y = clampf(position.y, screen.position.y + margin,screen.end.y - margin)


func on_collision_with_something(area: Area2D) -> void:
	
	on_collision_entered.emit(area.get_instance_id())
