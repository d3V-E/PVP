extends Node2D


@onready var next:TextureButton = $CanvasLayer/Next
@onready var back:TextureButton = $CanvasLayer/Previous

var page = 1

func _ready():
	next.pivot_offset = next.size / 2
	back.pivot_offset = back.size / 2




func _on_previous_button_down():
	var tween = get_tree().create_tween()
	tween.tween_property(back , "scale" , Vector2(.9 ,.9), .1)



func _on_previous_button_up():
	var tween = get_tree().create_tween()
	tween.tween_property(back , "scale" , Vector2(1 , 1) , .1)
	page -= 1



func _on_next_button_down():
	var tween = get_tree().create_tween()
	tween.tween_property(next , "scale" , Vector2(.9 , .9) ,.1)




func _on_next_button_up():
	var tween = get_tree().create_tween()
	tween.tween_property(next , "scale" , Vector2(1 , 1), .1)
	page += 1



func update():
	if page == 0:
		get_tree().change_scene_to_file("res://scenes/main_game.tscn")
