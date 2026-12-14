extends Node2D

@onready var screws: Node2D = $Screws

func _ready() -> void:
	screws.child_exiting_tree.connect(upd)


func upd(_g) -> void:
	if screws.get_child_count() <= 1:
		print("ye")
		$"../../../".beat()
