extends Node2D
var text = ""
var expression = Expression.new()
var regex = RegEx.new()
var valid_eq = false
var launch = false

#Colors
var default_color = Color("f1ffd8")
var default_textcolor = Color("0f2612")
var wrong_color = Color("ff8985ff")
var wrong_textcolor = Color("a4131dff")

#Size
var x_w = 1920
var y_w = 1080
var X = 200.0
var Y = 200*(9.0/16.0)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed("launch"):
		if valid_eq:
			launch = true
			$Label.text = "Lauching..."
			$Label.visible = true
			var curve = Curve2D.new()
			var points = plot_points(text, 0.5)
			for c in points:
				curve.add_point(c)
			$Path2D.curve = curve
			launch = true 
		else:
			$Label.text = "Invalid equation."
			$Label.visible = true
	if launch and Globals.game == 0:
		$Path2D/PathFollow2D.progress_ratio += 0.25*delta
		if $Path2D/PathFollow2D.progress_ratio >= 1.0:
			launch = false
			$Path2D/PathFollow2D.progress_ratio = 0.0
		

func _on_caixa_texto_text_changed() -> void:
	regex.compile("[a-z]|[A-Z]")
	#Obtains the text
	text = $Caixa_texto.get_text()					
	
	if text == "":
		$Label.visible = false
		valid_eq = false
		$Caixa_texto.add_theme_color_override("background_color", default_color)
		$Caixa_texto.add_theme_color_override("font_color", default_textcolor)
		return

	var error = expression.parse(text, ["x"])
	
	#Error message
	if error != OK:
		valid_eq = false
		$Label.visible = false
		$Caixa_texto.add_theme_color_override("background_color", wrong_color)
		$Caixa_texto.add_theme_color_override("font_color", wrong_textcolor)
		print(expression.get_error_text())
		return
	var result = expression.execute([5])
	
	#Valid equation
	if not expression.has_execute_failed():
		valid_eq = true
		$Label.visible = false
		$Caixa_texto.add_theme_color_override("background_color", default_color)
		$Caixa_texto.add_theme_color_override("font_color", default_textcolor)
		$curva.points = plot_points(text, 0.1)
		print(text)
	else:
		valid_eq = false
		$Label.visible = false
		$Caixa_texto.add_theme_color_override("background_color", wrong_color)
		$Caixa_texto.add_theme_color_override("font_color", wrong_textcolor)
		return
		
func plot_points(text: String, interval: float)->PackedVector2Array:
	var coord : PackedVector2Array = []
	var x = 0
	var xn = 0
	var y = y_w
	expression.parse(text, ["x"])
	
	while (x <= X and 0<= y and y <= y_w):
		y = (Y-expression.execute([x]))/Y
		y = int(y*y_w)
		xn = int((x/X)*x_w)
		var coord1 = Vector2(xn, y)
		x += interval
		y = (Y-expression.execute([x]))/Y
		y = int(y*y_w)
		xn = int((x/X)*x_w)
		var coord2 = Vector2(xn, y)
		coord.append_array([coord1, coord2])
		x += interval
	return coord

func _on_test_pressed() -> void:
	if valid_eq:
		launch = true
		$Label.text = "Lauching..."
		$Label.visible = true
		var curve = Curve2D.new()
		var points = plot_points(text, 0.5)
		for c in points:
			curve.add_point(c)
		$Path2D.curve = curve
		launch = true 
	else:
		$Label.text = "Invalid equation."
		$Label.visible = true
		
		
	
