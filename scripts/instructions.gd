extends Node2D


@onready var next:TextureButton = $CanvasLayer/Next
@onready var back:TextureButton = $CanvasLayer/Previous

@onready var si:Sprite2D = $CanvasLayer/ShieldIcon
@onready var pi:Sprite2D = $CanvasLayer/PoisonIndicator
@onready var di:Sprite2D = $CanvasLayer/DamageBoostIcon
@onready var pip:Sprite2D = $CanvasLayer/PlagueIndicator
@onready var ic:Sprite2D = $CanvasLayer/IndicatorTurn

var page = 1

func _ready():
	next.pivot_offset = next.size / 2
	back.pivot_offset = back.size / 2
	update()




func _on_previous_button_down():
	var tween = get_tree().create_tween()
	tween.tween_property(back , "scale" , Vector2(.9 ,.9), .1)



func _on_previous_button_up():
	var tween = get_tree().create_tween()
	tween.tween_property(back , "scale" , Vector2(1 , 1) , .1)
	page -= 1
	update()



func _on_next_button_down():
	var tween = get_tree().create_tween()
	tween.tween_property(next , "scale" , Vector2(.9 , .9) ,.1)




func _on_next_button_up():
	var tween = get_tree().create_tween()
	tween.tween_property(next , "scale" , Vector2(1 , 1), .1)
	page += 1
	update()



func update():
	if page == 0:
		get_tree().change_scene_to_file("res://scenes/main_game.tscn")
	if page == 1:
		s1()
	if page == 2:
		s2()
	if page == 3:
		s3()



func s1():
	si.visible = false
	pi.visible = false
	di.visible = false
	pip.visible = false
	ic.visible = true
	next.visible = true
	$CanvasLayer/Info.text = "This indicator is found next to the player tag to indicate whose turn it is to play
	When playing it is only one turn per person and then it cycles back and player 1 always starts
	The player starts with 500 out of 1000 hp and healing after that will not add extra as it caps at 1000 hp"


func s2():
	si.visible = true
	pi.visible = true
	di.visible = true
	pip.visible = true
	ic.visible = false
	next.visible = true
	$CanvasLayer/Info.text = "These are inidcators above the player tag to identify the effect placed on the user
	-Shield is to mark the shield effect
	-Up arrow is to mark the damage boost
	-Bubbles is to mark poison
	-Skull is to mark the plague effect
	Each card effect can be seen on the right side of the screen when hovering over the card
	Cards on cooldown are tinted"


func s3():
	si.visible = false
	pi.visible = false
	di.visible = false
	pip.visible = false
	ic.visible = false
	next.visible = false
	$CanvasLayer/Info.text = "Shield and boost only protect and boost select cards
	-Strike
	-Vampire
	-Meteor
	Poison damage cards are markex in format num x num to mark the damage over how many turns and + num to mark the initial damage
	Poison effects can be cured using clean card
	Boost 1.5x the damage but also takes one turn and boosts the next select card"
