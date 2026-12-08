#This tracks the score
extends Node2D

var score = 0

func _ready():
	score = 0
	screen_size = get_window().size
