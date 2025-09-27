
extends Node2D

func _ready():
	$Area2D.body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body.is_in_group("Player"):
		get_tree().quit()   # يقفل اللعبة كلها
		# أو لو عايز شاشة فوز:
		# get_tree().change_scene_to_file("res://WinScreen.tscn")
