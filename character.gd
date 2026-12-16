extends Area2D

@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var sprite_2d: Sprite2D = $Sprite2D

#Parameters

@export var speed: float = 500.0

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
	
