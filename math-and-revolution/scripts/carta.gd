extends CharacterBody2D
var particle = preload("res://scenes/particles.tscn")
var exploded = false

func _process(delta: float) -> void:
	if Globals.game == -1 and !exploded:
		var instance_particle = particle.instantiate()
		get_parent().add_child(instance_particle)
		instance_particle.get_child(0).global_position = global_position
		instance_particle.get_child(0).global_rotation = global_rotation
		instance_particle.get_child(0).emitting = true
		exploded = true
		
