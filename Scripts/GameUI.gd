extends Control

@onready var score_texture = %Score/ScoreTexture
@onready var score_label = %Score/ScoreLabel

func _process(_delta):
	
	score_label.text = "x %d" % GameManager.score
