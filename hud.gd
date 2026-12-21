extends CanvasLayer

@onready var score_label: Label = %ScoreLabel
@onready var lives_label: Label = %LivesLabel
@onready var start_button: Button = %StartButton

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_start_button_pressed() -> void:
	pass # Replace with function body.
	
func update_score(score):
	%ScoreLabel.text = "Score :" + str(score)

func update_lives(lives):
	%LivesLabel.text = "Lives :" + str(lives)
