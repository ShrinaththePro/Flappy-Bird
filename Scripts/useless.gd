# Please disregard this, this was me learning GDScript
extends Node

func _ready():
	$Label.text = "Shrinath is a Pro"
	$Label.modulate = Color.MAROON
	
func _input(event):
	# What happens when you press space
	var random_int = randi_range(1, 20)
	if event.is_action_pressed("Jump") and random_int >= 9:
		$Label.modulate = Color.MISTY_ROSE
	else:
		$Label.modulate = Color.GOLDENROD
	if event.is_action_released("Jump"):
		$Label.modulate = Color.MAROON
	
	# What happens when you press right arrow.
	
	if event.is_action_pressed("Right"):
		var items = ["Potion", "Sword", "Shield"]
		var random_item = randi_range(0, 2)
		print(items[random_item])
		var random_stuff = randi_range(0,10)
		if random_stuff >= 5:
			items[1] = "GreatSword"
			print(items[1])
			items.append("Treasure Chest")
			items.remove_at(2)
			print(items.length[2])

	if event.is_action_pressed("Left"):
		$Label.modulate = Color.SLATE_GRAY
		var stats = ["Health", "Attack", "Defense"]
		for i in range(1):
			var x = randi_range(0, 2)
			print(stats[x])
			
	#if event.is.action_pressed("Up"):
		var players = {
			"left": 50,
			"right": 100,
			"up": 150,
		}
		print(players)
