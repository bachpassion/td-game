extends Node3D

@onready var dragon: Node3D = $Dragon
@onready var tower: Node3D = $"."
@onready var timer: Timer = $Timer


var in_range = []
var direction = Vector3.ZERO
var attack_ready = true
var current = null




# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	current = current_target()
	#print(current)
	if in_range.size() > 0 and attack_ready:
		attack_ready = false
		damage_target(current)
		timer.start()

func _on_range_area_entered(area: Area3D) -> void:
	if area.get_parent() is Enemy:
		#print(str(area) + "In range")
		in_range.append(area)
		#print(in_range)
		
		

func _on_range_area_exited(area: Area3D) -> void:
	if area.get_parent() is Enemy:
		#print(str(area) + "Left range")
		for i in in_range:
			if i == area:
				var index = in_range.find(i)
				in_range.remove_at(index)
	#print(in_range)
	
func current_target():
	var furthest = null
	var furthest_progress = 0
	for i in in_range:
		var enemy = i.get_parent()
		var progress = enemy.get_parent().progress_ratio
		if progress > furthest_progress:
			furthest = enemy
			furthest_progress = progress
	return furthest
		
		
func damage_target(target):
	dragon.look_at(target.global_position, Vector3.UP, true)
	target.take_damage()


func _on_timer_timeout() -> void:
	attack_ready = true
