extends Node2D

var player=""
var bot=""
var player_score=0
var bot_score=0
var max_score=3

func _on_scissors_pressed():
	$player.play("scissors")
	player="scissors"
	bot_move()
	chek_round_conclusion()

func _on_stone_pressed():
	$player.play("stone")
	player="stone"
	bot_move()
	chek_round_conclusion()
func _on_paper_pressed():
	$player.play("paper")
	player="paper"
	bot_move()
	chek_round_conclusion()
	
	
func bot_move(): 
	randomize()
	var number=int(rand_range(0,3))#float - #int
#   print(numder)
	if number==0:
		bot="paper"
		$bot.play("paper")
	if number==1:
		bot="scissors"
		$bot.play("scissors")
	if number==2:
		bot="stone"
		$bot.play("stone")

func chek_round_conclusion():
	if bot==player:
		print("draw")
	elif player=="paper" and bot=="stone":
		player_score+=1
	elif player=="stone" and bot=="scissors":
		player_score+=1
	elif player=="scissors" and bot=="stone":
		player_score+=1
	else:
		bot_score+=1
# print(player_score)
# print(bot_score)
	$Label.text=str(player_score)+"/"+str(bot_score)
	if player_score==max_score:
		$Label.text+="\n Player won!"
	if bot_score==max_score:
		$Label.text+="\n bot won!"
	if player_score==max_score or bot_score==max_score:
		get_tree().paused=true
		$Button.visible=true

func _on_Button_pressed():
	get_tree().reload_current_scene()
	get_tree().paused=false
