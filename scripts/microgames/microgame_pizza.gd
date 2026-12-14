extends Node2D



var target_toppins:Array[int] = [
	randi_range(0,4),
	randi_range(0,4),
	randi_range(0,4),
	randi_range(0,4),
]
@onready var topping_str: Control = $Control
@onready var pizza: Area2D = $Pizza
var dragging:Node = null


func _ready() -> void:
	for i in range(target_toppins.size()):
		topping_str.get_child(i).text = str(target_toppins[i])
	pizza.area_entered.connect(check_for_toppins)


func check_for_toppins(_ar) -> void:
	var counter:Array[int] = [0,0,0,0]
	for i in pizza.get_overlapping_areas():
		counter[i.topping] += 1
	if counter == target_toppins:
		$"../../../".beat()
		
