extends Node2D


@onready var instruct:TextureButton = $"Main Canvas/instructions"
@onready var pointerp1:Sprite2D = $"Main Canvas/Pointer1"
@onready var pointerp2:Sprite2D = $"Main Canvas/Pointer2"
@onready var healbackground:Sprite2D = $"Main Canvas/Heal"
@onready var dmgbackground:Sprite2D = $"Main Canvas/Damage"
@onready var strike:TextureButton = $"Main Canvas/Strike"
@onready var vampire:TextureButton = $"Main Canvas/Vampire"
@onready var meteor:TextureButton = $"Main Canvas/Meteor"
@onready var quickheal:TextureButton = $"Main Canvas/Quick Heal"
@onready var clean:TextureButton = $"Main Canvas/Clean"
@onready var light:TextureButton = $"Main Canvas/Light"
@onready var minipotion:TextureButton = $"Main Canvas/Mini poison"
@onready var plague:TextureButton = $"Main Canvas/Plague"
@onready var boost:TextureButton = $"Main Canvas/Boost"
@onready var sheild :TextureButton = $"Main Canvas/Sheild"
@onready var winback:Sprite2D = $"Main Canvas/Game Over"
@onready var p1ht : RichTextLabel = $"Main Canvas/Header/Player 1 Health"
@onready var p2ht:RichTextLabel = $"Main Canvas/Header/Player 2 Health"


@onready var sp1:Sprite2D = $"Main Canvas/Shieldp1"
@onready var sp2 : Sprite2D = $"Main Canvas/Shieldp2"

@onready var btp1:Sprite2D = $"Main Canvas/Boostp1"
@onready var btp2 :Sprite2D = $"Main Canvas/Boostp2"

@onready var pip1 :Sprite2D = $"Main Canvas/Poisonp1"
@onready var pip2:Sprite2D = $"Main Canvas/Poisonp2"

@onready var plgp1:Sprite2D = $"Main Canvas/Plaguep1"
@onready var plgp2:Sprite2D = $"Main Canvas/Plaguep2"

var player1h = 500
var player2h = 500
var player1max = 1000
var player2max = 1000
var turn = "PLAYER1"
var player1boost = 1
var player2boost = 1


var strikedmg = 75


var vampiredmg = 65
var vampireheal = 35
var vampirep1 = 0
var vampirep2 = 0

var meteordmg = 150
var meteorp1 = 0
var meteorp2 = 0

var quickhealc = 50

var cleanp1 = 0
var cleanp2 = 0
var passivedmgp1 = false
var passivedmgp2 = false
var cleanheal = 30

var lightheal = 125
var lightcp1 = 0
var lightcp2 = 0

var posionpassive = 20
var posioncountp1 = 0
var poisoncountp2 = 0

var posioncdp1 = 0
var posioncdp2 = 0

var plaguedmg = 75
var plaguetimep1 = 0
var plaguetimep2 = 0

var plaguecdp1 = 0
var plaguecdp2 = 0

var sheildp1 = false
var shieldp2 = false

var boostp1 = false
var boostcountp1 = 0
var boostcountp2 = 0
var boostp2 = false

var boostamnt = 1.5


func _ready():
	noinfo()
	instruct.pivot_offset = instruct.size / 2
	healbackground.visible = false
	dmgbackground.visible = false
	strike.pivot_offset = strike.size / 2
	vampire.pivot_offset = vampire.size / 2
	meteor.pivot_offset = meteor.size / 2
	quickheal.pivot_offset = quickheal.size / 2
	clean.pivot_offset = clean.size / 2
	light.pivot_offset = light.size / 2
	minipotion.pivot_offset = minipotion.size / 2
	plague.pivot_offset = plague.size / 2
	boost.pivot_offset = boost.size / 2
	sheild.pivot_offset = sheild.size / 2
	winback.visible = false
	sp1.visible = false
	sp2.visible = false
	btp1.visible = false
	btp2.visible = false
	pip1.visible = false
	pip2.visible = false
	plgp1.visible = false
	plgp2.visible = false
	vampire.self_modulate = Color(1.0 , 1.0 , 1.0 , 1.0)
	meteor.self_modulate = Color(1.0 ,1.0 , 1.0 , 1.0)
	clean.self_modulate = Color(1.0 , 1.0 , 1.0 , 1.0)
	light.self_modulate = Color(1.0 , 1.0 , 1.0 , 1.0)
	minipotion.self_modulate = Color(1.0 , 1.0 , 1.0 , 1.0)
	plague.self_modulate = Color(1.0 , 1.0 , 1.0 , 1.0)
	update_ui()
	p1ht.text = str(player1h) + " / " + str(player1max)
	p2ht.text = str(player2h) + " / " + str(player2max)



func damageanim():
	dmgbackground.visible = true
	await get_tree().create_timer(0.2).timeout
	dmgbackground.visible = false


func healanim():
	healbackground.visible = true
	await get_tree().create_timer(0.2).timeout
	healbackground.visible = false







func _on_strike_button_down():
	var tween = get_tree().create_tween()
	tween.tween_property(strike , "scale" , Vector2(.9 ,.9), .1)





func _on_strike_button_up():
	var tween = get_tree().create_tween()
	tween.tween_property(strike , "scale" , Vector2(1 , 1) , .1)
	if turn == "PLAYER1":
		if shieldp2 == false:
			if boostp1 == true:
				player2h -= (75 * boostamnt)
			else:
				player2h -= 75
		p2ht.text = str(player2h) + " / " + str(player2max)
		shieldp2 = false
		sp2.visible = false
		damageanim()
		turncooldown()
		turn = "PLAYER2"
		update_ui()
	elif turn == "PLAYER2":
		if sheildp1 == false:
			if boostp2 == true:
				player1h -= (75 * boostamnt)
			else:
				player1h -= 75
		sheildp1 = false
		sp1.visible = false
		p1ht.text = str(player1h) + " / " + str(player1max)
		damageanim()
		turncooldown()
		turn = "PLAYER1"
		update_ui()



func update_ui():
	if player1h <= 0:
		$"Main Canvas/Game Over/Win".text = "PLAYER 2 WINS"
		gameover()
	if player2h <= 0:
		$"Main Canvas/Game Over/Win".text = "PLAYER 1 WINS"
		gameover()
	
	p1ht.text = str(player1h) + " / " + str(player1max)
	p2ht.text = str(player2h) + " / " + str(player2max)
	if sheildp1 == true:
		sp1.visible = true
	
	if shieldp2 == true:
		sp2.visible = true
	
	
	
	if turn == "PLAYER1":
		pointerp1.visible = true
		pointerp2.visible = false
		if vampirep1 > 0:
			vampire.self_modulate = Color(0.3 , 0.3 , 0.3 , 1.0)
		else:
			vampire.self_modulate = Color(1.0 , 1.0 , 1.0 , 1.0)
	
		if meteorp1 > 0:
			meteor.self_modulate = Color(0.3 , 0.3 , 0.3 , 1.0)
		else:
			meteor.self_modulate = Color(1.0 , 1.0 , 1.0 , 1.0)
		
		if cleanp1 > 0:
			clean.self_modulate = Color(0.3 , 0.3 , 0.3 , 1.0)
		else:
			clean.self_modulate = Color(1.0 , 1.0 , 1.0 , 1.0)
		
		if lightcp1 > 0:
			light.self_modulate = Color(0.3 , 0.3 , 0.3 , 1.0)
		else:
			light.self_modulate = Color(1.0 , 1.0 , 1.0 , 1.0)
		
		if posioncdp1 > 0:
			minipotion.self_modulate = Color(0.3 , 0.3 , 0.3 , 1.0)
		else:
			minipotion.self_modulate = Color(1.0 , 1.0 , 1.0, 1.0)
		
		if plaguecdp1 > 0:
			plague.self_modulate = Color(0.3 , 0.3 , 0.3 , 1.0)
		else:
			plague.self_modulate = Color(1.0 , 1.0 , 1.0, 1.0)
	
	
	elif turn == "PLAYER2":
		pointerp1.visible = false
		pointerp2.visible = true
		if vampirep2 > 0:
			vampire.self_modulate = Color(0.3 , 0.3 , 0.3 , 1.0)
		else:
			vampire.self_modulate = Color(1.0 , 1.0 , 1.0 , 1.0)
	
		if meteorp2 > 0:
			meteor.self_modulate = Color(0.3 ,0.3 , 0.3 , 1.0)
		else:
			meteor.self_modulate = Color(1.0 , 1.0 , 1.0 , 1.0 )
		
		if cleanp2 > 0:
			clean.self_modulate = Color(0.3 , 0.3 , 0.3 , 1.0)
		else:
			clean.self_modulate = Color(1.0 , 1.0 , 1.0 , 1.0)
		
		if lightcp2 > 0:
			light.self_modulate = Color(0.3 , 0.3 , 0.3 , 1.0)
		else:
			light.self_modulate = Color(1.0 , 1.0 , 1.0 , 1.0)
		
		if posioncdp2 > 0:
			minipotion.self_modulate = Color(0.3 , 0.3 , 0.3 , 1.0)
		else:
			minipotion.self_modulate = Color(1.0 , 1.0 , 1.0, 1.0)
		
		if plaguecdp2 > 0:
			plague.self_modulate = Color(0.3 , 0.3 , 0.3 , 1.0)
		else:
			plague.self_modulate = Color(1.0 , 1.0 , 1.0, 1.0)




func _on_auto_update_timeout():
	update_ui()






func _on_vampire_button_down():
	if turn == "PLAYER1" and vampirep1 == 0:
		var tween = get_tree().create_tween()
		tween.tween_property(vampire , "scale" , Vector2(.9 ,.9) , .1)
	if turn == "PLAYER2" and vampirep2 == 0:
		var tween = get_tree().create_tween()
		tween.tween_property(vampire , "scale" , Vector2(.9 ,.9) ,.1)






func _on_vampire_button_up():
	if turn == "PLAYER1" and vampirep1 == 0:
		var tween = get_tree().create_tween()
		tween.tween_property(vampire , "scale" , Vector2(1 ,1) , .1)
		player1h += vampireheal
		if shieldp2 == false:
			if boostp1 == true:
				player2h -= (vampiredmg * boostamnt)
			else:
				player2h -= vampiredmg
		shieldp2 = false
		sp2.visible = false
		vampirep1 = 2
		turncooldown()
		turn = "PLAYER2"
		update_ui()
		healanim()
		damageanim()
	
	
	
	elif turn == "PLAYER2" and vampirep2 == 0:
		var tween = get_tree().create_tween()
		tween.tween_property(vampire , "scale" , Vector2(1 ,1) ,.1)
		player2h += vampireheal
		if sheildp1 == false:
			if boostp2 == true:
				player1h -= (vampiredmg * boostamnt)
			else:
				player1h -= vampiredmg
		sheildp1 = false
		sp1.visible = false
		vampirep2 = 2
		turncooldown()
		turn = "PLAYER1"
		update_ui()
		healanim()
		damageanim()



func turncooldown():
	if turn == "PLAYER1":
		if vampirep1 > 0:
			vampirep1 -= 1
		
		if meteorp1 > 0:
			meteorp1 -= 1
		
		if cleanp1 > 0:
			cleanp1 -= 1
		
		if posioncdp1 > 0:
			posioncdp1 -= 1
		
		if posioncountp1 > 0:
			pip2.visible = true
			player2h -= posionpassive
			posioncountp1 -= 1
		else:
			pip2.visible = false
		
		if plaguecdp1 > 0:
			plaguecdp1 -= 1
		
		if plaguetimep1 > 0:
			plgp2.visible = true
			player2h -= plaguedmg
			plaguetimep1 -= 1
		else:
			plgp2.visible = false
		
		
		if boostcountp1 > 0:
			boostcountp1 -= 1
			btp1.visible = true
		
		if boostcountp1 == 0:
			boostp1 = false
			btp1.visible = false
		
		if lightcp1 > 0:
			lightcp1 -= 1

		
	elif turn == "PLAYER2":
		if vampirep2 > 0:
			vampirep2 -= 1
		
		if meteorp2 > 0:
			meteorp2 -= 1
		
		if cleanp2 > 0:
			cleanp2 -= 1
		
		if posioncdp2 > 0:
			posioncdp2 -= 1
		
		if poisoncountp2 > 0:
			pip1.visible = true
			player1h -= posionpassive
			poisoncountp2 -= 1
		else:
			pip1.visible = false
		
		if plaguecdp2 > 0:
			plaguecdp2 -= 1
		
		if plaguetimep2 > 0:
			plgp1.visible = true
			player1h -= plaguedmg
			plaguetimep2 -= 1
		else:
			plgp1.visible = false
		
		if boostcountp2 > 0:
			boostcountp2 -= 1
			btp2.visible = true
		
		if boostcountp2 == 0:
			boostp2 = false
			btp2.visible = false
		
		if lightcp2 > 0:
			lightcp2 -= 1










func _on_meteor_button_down():
	if turn == "PLAYER1" and meteorp1 == 0:
		var tween = get_tree().create_tween()
		tween.tween_property(meteor , "scale" , Vector2(.9 ,.9) , .1)
	if turn == "PLAYER2" and meteorp2 == 0:
		var tween = get_tree().create_tween()
		tween.tween_property(meteor , "scale" , Vector2(.9 ,.9) ,.1)





func _on_meteor_button_up():
	if turn == "PLAYER1" and meteorp1 == 0:
		var tween = get_tree().create_tween()
		tween.tween_property(meteor , "scale" , Vector2(1 ,1) , .1)
		if shieldp2 == false:
			if boostp1 == true:
				player2h -= (meteordmg * boostamnt)
			else:
				player2h -= meteordmg
		shieldp2 = false
		sp2.visible = false
		meteorp1 = 4
		turncooldown()
		turn = "PLAYER2"
		update_ui()
		damageanim()
	
	
	elif turn == "PLAYER2" and meteorp2 == 0:
		var tween = get_tree().create_tween()
		tween.tween_property(meteor , "scale" , Vector2(1 ,1) ,.1)
		if sheildp1 == false:
			if boostp2 == true:
				player1h -= (meteordmg * boostamnt)
			else:
				player1h -= meteordmg
		sheildp1 = false
		sp1.visible = false
		meteorp2 = 4
		turncooldown()
		turn = "PLAYER1"
		update_ui()
		damageanim()




func _on_quick_heal_button_down():
	var tween = get_tree().create_tween()
	tween.tween_property(quickheal , "scale" , Vector2(.9 ,.9) , .1)





func _on_quick_heal_button_up():
	var tween = get_tree().create_tween()
	tween.tween_property(quickheal , "scale" , Vector2(1 , 1) , .1)
	if turn == "PLAYER1":
		player1h = min(player1h + 50 , player1max)
		p1ht.text = str(player1h) + " / " + str(player1max)
		healanim()
		turncooldown()
		turn = "PLAYER2"
		update_ui()
	elif turn == "PLAYER2":
		player2h = min(player2h + 50 , player2max)
		p2ht.text = str(player2h) + " / " + str(player2max)
		healanim()
		turncooldown()
		turn = "PLAYER1"
		update_ui()








func _on_clean_button_down():
	if turn == "PLAYER1" and cleanp1 == 0:
		var tween = get_tree().create_tween()
		tween.tween_property(clean , "scale" , Vector2(.9 ,.9) , .1)
	if turn == "PLAYER2" and cleanp2 == 0:
		var tween = get_tree().create_tween()
		tween.tween_property(clean , "scale" , Vector2(.9 ,.9) ,.1)




func _on_clean_button_up():
	if turn == "PLAYER1" and cleanp1 == 0:
		var tween = get_tree().create_tween()
		tween.tween_property(clean , "scale" , Vector2(1 ,1) , .1)
		player1h = min(player1h + cleanheal , player1max)
		cleanp1 = 2
		pip1.visible = false
		plgp1.visible = false
		poisoncountp2 = 0
		plaguetimep2 = 0
		turncooldown()
		turn = "PLAYER2"
		update_ui()
		healanim()
	
	
	
	
	elif turn == "PLAYER2" and cleanp2 == 0:
		var tween = get_tree().create_tween()
		tween.tween_property(clean , "scale" , Vector2(1 ,1) ,.1)
		player2h = min(player2h + cleanheal , player2max)
		cleanp2 = 2
		pip2.visible = false
		plgp2.visible = false
		posioncountp1 = 0
		plaguetimep1 = 0
		turncooldown()
		turn = "PLAYER1"
		update_ui()
		healanim()






func _on_light_button_down():
	if turn == "PLAYER1" and lightcp1 == 0:
		var tween = get_tree().create_tween()
		tween.tween_property(light , "scale" , Vector2(.9 ,.9) , .1)
	if turn == "PLAYER2" and lightcp2 == 0:
		var tween = get_tree().create_tween()
		tween.tween_property(light , "scale" , Vector2(.9 ,.9) ,.1)




func _on_light_button_up():
	if turn == "PLAYER1" and lightcp1 == 0:
		var tween = get_tree().create_tween()
		tween.tween_property(light , "scale" , Vector2(1 ,1) , .1)
		player1h = min(player1h + lightheal , player1max)
		lightcp1 = 3
		turncooldown()
		turn = "PLAYER2"
		update_ui()
		healanim()
	
	elif turn == "PLAYER2" and lightcp2 == 0:
		var tween = get_tree().create_tween()
		tween.tween_property(light , "scale" , Vector2(1 ,1) ,.1)
		player2h = min(player2h + lightheal , player2max)
		lightcp2 = 3
		turncooldown()
		turn = "PLAYER1"
		update_ui()
		healanim()





func _on_mini_poison_button_down():
	if turn == "PLAYER1" and posioncdp1 == 0:
		var tween = get_tree().create_tween()
		tween.tween_property(minipotion , "scale" , Vector2(.9 ,.9) , .1)
	if turn == "PLAYER2" and posioncdp2 == 0:
		var tween = get_tree().create_tween()
		tween.tween_property(minipotion , "scale" , Vector2(.9 ,.9) ,.1)





func _on_mini_poison_button_up():
	if turn == "PLAYER1" and posioncdp1 == 0:
		var tween = get_tree().create_tween()
		tween.tween_property(minipotion , "scale" , Vector2(1 ,1) , .1)
		player2h -= posionpassive
		posioncdp1 = 3
		posioncountp1 = 3
		turncooldown()
		turn = "PLAYER2"
		update_ui()
		damageanim()
	
	elif turn == "PLAYER2" and posioncdp2 == 0:
		var tween = get_tree().create_tween()
		tween.tween_property(minipotion , "scale" , Vector2(1 ,1) ,.1)
		player1h -= posionpassive
		posioncdp2 = 3
		poisoncountp2 = 3
		turncooldown()
		turn = "PLAYER1"
		update_ui()
		damageanim()






func _on_plague_button_down():
	if turn == "PLAYER1" and plaguecdp1 == 0:
		var tween = get_tree().create_tween()
		tween.tween_property(plague , "scale" , Vector2(.9 ,.9) , .1)
	if turn == "PLAYER2" and plaguecdp2 == 0:
		var tween = get_tree().create_tween()
		tween.tween_property(plague , "scale" , Vector2(.9 ,.9) ,.1)




func _on_plague_button_up():
	if turn == "PLAYER1" and plaguecdp1 == 0:
		var tween = get_tree().create_tween()
		tween.tween_property(plague, "scale" , Vector2(1 ,1) , .1)
		player2h -= plaguedmg
		plaguecdp1 = 5
		plaguetimep1 = 2
		turncooldown()
		turn = "PLAYER2"
		update_ui()
		damageanim()
	
	
	
	
	
	elif turn == "PLAYER2" and plaguecdp2 == 0:
		var tween = get_tree().create_tween()
		tween.tween_property(plague , "scale" , Vector2(1 ,1) ,.1)
		player1h -= plaguedmg
		plaguecdp2 = 5
		plaguetimep2 = 2
		turncooldown()
		turn = "PLAYER1"
		update_ui()
		damageanim()




func _on_boost_button_down():
	if turn == "PLAYER1":
		var tween = get_tree().create_tween()
		tween.tween_property(boost , "scale" , Vector2(.9 ,.9) , .1)
	if turn == "PLAYER2":
		var tween = get_tree().create_tween()
		tween.tween_property(boost , "scale" , Vector2(.9 ,.9) ,.1)




func _on_boost_button_up():
	if turn == "PLAYER1":
		var tween = get_tree().create_tween()
		tween.tween_property(boost, "scale" , Vector2(1 ,1) , .1)
		boostp1 = true
		boostcountp1 = 2
		turncooldown()
		turn = "PLAYER2"
		update_ui()
	
	elif turn == "PLAYER2":
		var tween = get_tree().create_tween()
		tween.tween_property(boost , "scale" , Vector2(1 ,1) ,.1)
		boostp2 = true
		boostcountp2 = 2
		turncooldown()
		turn = "PLAYER1"
		update_ui()






func _on_sheild_button_down():
	if turn == "PLAYER1":
		var tween = get_tree().create_tween()
		tween.tween_property(sheild , "scale" , Vector2(.9 ,.9) , .1)
	if turn == "PLAYER2":
		var tween = get_tree().create_tween()
		tween.tween_property(sheild , "scale" , Vector2(.9 ,.9) ,.1)




func _on_sheild_button_up():
	if turn == "PLAYER1":
		var tween = get_tree().create_tween()
		tween.tween_property(sheild , "scale" , Vector2(1 ,1) , .1)
		sheildp1 = true
		sp1.visible = true
		turncooldown()
		turn = "PLAYER2"
		update_ui()
	
	elif turn == "PLAYER2":
		var tween = get_tree().create_tween()
		tween.tween_property(sheild, "scale" , Vector2(1 ,1) ,.1)
		shieldp2 = true
		sp2.visible = true
		turncooldown()
		turn = "PLAYER1"
		update_ui()



func noinfo():
	$"Main Canvas/Info".text = ""




func _on_strike_mouse_entered():
	$"Main Canvas/Info".text = "STRIKE

75 DMG

NO COOLDOWN"






func _on_strike_mouse_exited():
	noinfo()





func _on_vampire_mouse_entered():
	$"Main Canvas/Info".text = "VAMPIRE

65 DMG

35 HEAL

2 TURN COOLDOWN"







func _on_vampire_mouse_exited():
	noinfo()





func _on_meteor_mouse_entered():
	$"Main Canvas/Info".text = "METEOR

150 DMG

4 TURN COOLDOWN"






func _on_meteor_mouse_exited():
	noinfo()





func _on_quick_heal_mouse_entered():
	$"Main Canvas/Info".text = "QUICK HEAL

50 HEAL

NO COOLDOWN"





func _on_quick_heal_mouse_exited():
	noinfo()




func _on_clean_mouse_entered():
	$"Main Canvas/Info".text = "CLEAN

30 HEAL

2 TURN COOLDOWN

CLEARS ALL POISON"





func _on_clean_mouse_exited():
	noinfo()






func _on_light_mouse_entered():
	$"Main Canvas/Info".text = "LIGHT

125 HEAL

3 TURN COOLDOWN"





func _on_light_mouse_exited():
	noinfo()






func _on_mini_poison_mouse_entered():
	$"Main Canvas/Info".text = "POISON

20 X 3 + 20 DMG

3 TURN COOLDOWN"






func _on_mini_poison_mouse_exited():
	noinfo()




func _on_plague_mouse_entered():
	$"Main Canvas/Info".text = "PLAGUE

75 X 2 + 75 DMG

5 TURN COOLDOWN"


func _on_plague_mouse_exited():
	noinfo()





func _on_boost_mouse_entered():
	$"Main Canvas/Info".text = "BOOST

1.5 DMG BOOST

LASTS 2 TURNS

NO COOLDOWN

DOES NOT STACK"







func _on_boost_mouse_exited():
	noinfo()





func _on_sheild_mouse_entered():
	$"Main Canvas/Info".text = "SHIELD

BLOCKS ONLY:
-STRIKE
-METEOR
-VAMPIRE

DOES NOT STACK

NO COOLDOWN"






func _on_sheild_mouse_exited():
	noinfo()



func gameover():
	winback.visible = true




func _on_instructions_button_down():
	var tween = get_tree().create_tween()
	tween.tween_property(instruct , "scale" , Vector2(.9 , .9), .1)




func _on_instructions_button_up():
	var tween = get_tree().create_tween()
	tween.tween_property(instruct , "scale" , Vector2(1 , 1) , .1)
	get_tree().change_scene_to_file("res://scenes/instructions.tscn")
