extends Node2D


var code:int = randi_range(100000,999999)
@onready var input: LineEdit = $Control/Label2
@onready var sprite_2d_2: Sprite2D = $Sprite2D2

func _ready() -> void:
	$Label.text = str(code)
	for i in $Control/GridContainer.get_children():
		i.pressed.connect(input_num.bind(i.text,i))



func input_num(num,btn:Control) -> void:
	btn.offset_transform_scale = Vector2(4,0.75)
	create_tween().tween_property(btn,"offset_transform_scale",Vector2(1,1),0.25).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	if num == "n":
		input.clear()
	elif num == "y":
		if input.text == str(code):
			$"../../../".beat()
			sprite_2d_2.show()
			create_tween().tween_property(sprite_2d_2,"scale",Vector2(1,1),0.5).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
		input.clear()
	else:
		input.text += num
	
	
	
