extends Control

var score = 0
var time_left = 5
var orders_completed = 0
var flowers = ["Rose", "Sunflower", "Tulip", "Daisy"]
var current_order = []
var selected_flowers= []
var game_over = false

func _ready():
	$WinScreen.visible = false
	$LoseScreen.visible = false
	generate_order()
	update_ui()

func _process(delta):
	if game_over:
		return
	time_left -= delta
	if time_left <= 0:
		time_left = 0
		game_over = true
		show_result(false)
	update_ui()

func generate_order():
	selected_flowers.clear()
	current_order.clear()
	var flower_count = randi_range(1,3)
	for i in range(flower_count):
		var flower = flowers.pick_random()
		if not current_order.has(flower):
			current_order.append(flower)
	$OrderPanel/OrderLabel.text = "Customer wants " + " + ".join(current_order)

func update_ui():
	$Score.text = "score: " + str(score)
	$TimerLabel.text = "timer: " + str(ceil(time_left))

func select_flower(flower):
	if game_over:
		return
	if not selected_flowers.has(flower):
		selected_flowers.append(flower)
	
func _on_rose_pressed():
		select_flower("Rose")
func _on_sunflower_pressed():
		select_flower("Sunflower")
func _on_tulip_pressed():
		select_flower("Tulip")
func _on_daisy_pressed():
		select_flower("Daisy")
func _on_deliver_pressed():
	if game_over:
		return
	if selected_flowers.size() == current_order.size():
		var correct = true
		for flower in current_order:
			if not selected_flowers.has(flower):
				correct = false
			if correct:
				score += 10
				orders_completed += 1
				$OrderPanel/OrderLabel.text = "Love it! thankss + 10 Points"
				if orders_completed >= 10 and score >= 100:
					game_over = true
					show_result(true)
				else:
					generate_order()
			else:
				$OrderPanel/OrderLabel.text = "Wrong one! try again :c"
	else:
		$OrderPanel/OrderLabel.text = "Complete the bouquet first"
			
	selected_flowers.clear
	update_ui()
		
func show_result(won):
	if won:
		$WinScreen.visible = true
		$LoseScreen.visible = false
	else:
		$LoseScreen.visible = true
		$WinScreen.visible = false
		


func _on_winretrybutton_pressed():
	get_tree().reload_current_scene()
func _on_loseretry_pressed():
	get_tree().reload_current_scene()
