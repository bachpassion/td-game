extends Node3D

@onready var health: ProgressBar = $ProgressBar

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_3d_area_entered(area: Area3D) -> void:
	print("Base Entered")
	health.value -= 10
	is_base_dead()
	
func is_base_dead():
	if health.value <= 10:
		print("Game over")
