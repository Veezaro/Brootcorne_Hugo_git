extends CanvasLayer

@onready var score_label: Label = %ScoreLabel
@onready var lives_label: Label = %LivesLabel
@onready var start_button: Button = %StartButton
@onready var message: Label = $Message
@onready var message_timer: Timer = $Message/MessageTimer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_start_button_pressed() -> void:
	%StartButton.hide()
	
	
func update_score(score):
	%ScoreLabel.text = "Score :" + str(score)

func update_lives(lives):
	%LivesLabel.text = "Lives :" + str(lives) +"/5"

func show_message(text):
	$Message.text = text
	$Message.show()
	$Message/MessageTimer.start()
	
func _on_message_timer_timeout():
	$Message.hide()
	
func show_game_over():
	show_message("Game Over!")
	await $Message/MessageTimer.timeout
	
	$Message.text = "Explorer of the belt : A TP Project
By Brootcorne Hugo"
	$Message.show()
	
	await get_tree().create_timer(1.0).timeout
	$StartButton.show()
