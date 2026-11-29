class_name Fruit
extends Node2D

signal fruit_collected
signal fruit_score_changed(score: int)

const FRUIT_TYPES: Array[StringName] = [&"Apple", &"Banana", &"Cherry", &"Kiwi", &"Melon", &"Orange", &"Pineapple", &"Strawberry"]

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D


func _ready() -> void:
	($Area2D as Area2D).body_entered.connect(_on_area_2d_body_entered)
	sprite.animation_finished.connect(queue_free)
	sprite.play(FRUIT_TYPES.pick_random())


func _on_area_2d_body_entered(_body: Node2D) -> void:
	fruit_collected.emit()
	fruit_score_changed.emit(100)
	sprite.play(&"collected")
