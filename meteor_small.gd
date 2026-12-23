extends Area2D
class_name small_meteor


@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D

@export var speed: float = 300.0
@export var damage: int = 1
var object_type = Main.ObjectType.DAMAGE

# Called when the node enters the scene tree for the first time.
signal do_damage(damage:int)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	position.y += speed * delta

func on_being_hit(instanceID: int):
	if (get_instance_id() != instanceID):
		return
	
	audio_stream_player_2d.play()
	do_damage.emit(damage)
	
	set_process(false)
	visible = false
	
	await audio_stream_player_2d.finished
	queue_free()
