extends Node2D
class_name Main

@onready var character: Area2D = $Character
@onready var hud: CanvasLayer = $HUD
@onready var big_meteor_timer: Timer = $BigMeteorSpawner/BigMeteorTimer
@onready var small_meteor_timer: Timer = $SmallMeteorSpawner/SmallMeteorTimer
@onready var score_timer: Timer = $ScoreTimer
@onready var health_timer: Timer = $HealthSpawner/HealthTimer
@onready var points_timer: Timer = $PointsSpawner/PointsTimer
@onready var start_position: Marker2D = $StartPosition

#Parameters

var score: int = 0
var lives: int = 5

#Enum

enum ObjectType {HEAL, DAMAGE, POINTS}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Character.on_collision_entered.connect(hit_object)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_start_button_pressed() -> void:
	lives = 5
	score = 0
	$HUD.update_score(score)
	$HUD.update_lives(lives)
	$BigMeteorSpawner/BigMeteorTimer.start()
	$SmallMeteorSpawner/SmallMeteorTimer.start()
	$HealthSpawner/HealthTimer.start()
	$PointsSpawner/PointsTimer.start()
	$ScoreTimer.start()
	$HUD.show_message("Don't touch the meteors and try to collects some points !")
	$Character.visible = true
	$Character.position = $StartPosition.position
	$Character._process(true)
	
func game_over():
	$BigMeteorSpawner/BigMeteorTimer.stop()
	$SmallMeteorSpawner/SmallMeteorTimer.stop()
	$HealthSpawner/HealthTimer.stop()
	$PointsSpawner/PointsTimer.stop()
	$ScoreTimer.stop()
	$Character.visible = false
	$Character._process(false)
	$HUD.show_game_over()

func _on_score_timer_timeout() -> void:
	score += 1
	$HUD.update_score(score)

func hit_object(instanceID: int) -> void:
	
	var object = instance_from_id(instanceID)
	
	match object.object_type:
		ObjectType.HEAL:
			take_healing(instanceID)
		
		ObjectType.DAMAGE:
			take_damage(instanceID)
		ObjectType.POINTS:
			take_points(instanceID)
			
		

func take_healing(instanceID: int) -> void:
	
	var object = instance_from_id(instanceID)
	
	lives += object.healing
	object.on_being_heal(instanceID)
	
	if lives >= 5:
		lives = 5
	
	$HUD.update_lives(lives)
	

func take_damage(instanceID: int) -> void:
	
	var object = instance_from_id(instanceID)
	
	lives -= object.damage
	object.on_being_hit(instanceID)
	
	if lives <= 0:
		lives = 0
		game_over()
	elif lives == 1:
		$HUD.show_message("ATTENTION ! DANGER !")
		
	$HUD.update_lives(lives)

func take_points(instanceID: int) -> void:
	
	var object = instance_from_id(instanceID)
	
	score += object.scoring
	object.on_being_scored(instanceID)
	
	$HUD.update_score(score)
