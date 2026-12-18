extends Node2D
var text = FileAccess.get_file_as_string("res://levels.json")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var levels = JSON.parse_string(text)

	#Debbuging
	if levels != null:
		print(levels)
	else:
		print("Invalid JSON")
	
	var obstacles = levels["obstacles"]
	
	if len(obstacles) != 0:
		var scene = preload("res://scenes/obstacle.tscn")
		var instance_obstacle = scene.instantiate()
		for o in obstacles:
			add_child(instance_obstacle)
			instance_obstacle.global_position = Vector2(float(o["x"]),float(o["y"]))
			instance_obstacle = scene.instantiate()
		
	var win_pos = Vector2(float(levels["win"]["x"]),float(levels["win"]["y"]))
	$Win.global_position = win_pos
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Globals.game == 1:
		$Label.visible = true
		$Label.text = "you win yayy"
		await get_tree().create_timer(2.0).timeout
		$Label.visible= false
		Globals.game = 0
		get_tree().reload_current_scene()
		
	elif Globals.game == -1:
		$Label.visible = true
		$Label.text = "you lose buhhh"
		await get_tree().create_timer(2.0).timeout
		$Label.visible = false
		Globals.game = 0
		queue_free()
		get_tree().reload_current_scene()
	

func _on_area_2d_body_entered(body: Node2D) -> void:
	if Globals.game == 0:
		Globals.game = 1

func _on_lose_body_entered(body: Node2D) -> void:
	if Globals.game == 0:
		Globals.game = -1
