extends Node2D
class_name EnemyDetectComponent

var enemy_detect_area = load("res://components/enemy_detect/enemy_detect_area.tscn")

var front_area: Area2D
var back_area: Area2D
var left_area: Area2D
var right_area: Area2D
@export var front_open: bool
@export var back_open: bool
@export var left_open: bool
@export var right_open: bool

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	front_area = enemy_detect_area.instantiate()
	front_area.position = Vector2(-32, 0)
	add_child(front_area)
	back_area = enemy_detect_area.instantiate()
	back_area.position = Vector2(32, 0)
	add_child(back_area)
	left_area = enemy_detect_area.instantiate()
	left_area.position = Vector2(0, -32)
	add_child(left_area)
	right_area = enemy_detect_area.instantiate()
	right_area.position = Vector2(0, 32)
	add_child(right_area)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	front_open = not front_area.has_overlapping_areas()
	back_open = not back_area.has_overlapping_areas()
	left_open = not left_area.has_overlapping_areas()
	right_open = not right_area.has_overlapping_areas()
