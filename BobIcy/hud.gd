extends CanvasLayer

var start_y: float = NAN


func _process(_delta: float) -> void:
	var bob = get_tree().get_first_node_in_group("player")
	if not bob:
		bob = get_tree().root.find_child("Bob", true, false)
	if not bob:
		return
		
	if is_nan(start_y):
		start_y = bob.global_position.y

	var hp_comp = bob.get_node_or_null("HealthComponent")
	var health_label = find_child("HealthLabel", true, false)
	if hp_comp and health_label and "current" in hp_comp:
		health_label.text = "Health: " + str(hp_comp.current)
		
	if "coins" in bob:
		GameStats.coins = bob.coins
		var coins_label = find_child("CoinsLabel", true, false)
		if coins_label:
			coins_label.text = "Coins: " + str(bob.coins)
		
	var height_label = find_child("HeightLabel", true, false)
	var max_height_label = find_child("MaxHeightLabel", true, false)
	if height_label:
		var height_meters = max(0.0, (start_y - bob.global_position.y) / 32.0)
		GameStats.current_height = height_meters
		GameStats.max_height = max(GameStats.max_height, height_meters)
		height_label.text = "Height: %.1f m" % height_meters
		max_height_label.text = "Height: %.1f m" % max(GameStats.max_height, height_meters)
