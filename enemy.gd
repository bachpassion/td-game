class_name Enemy
extends Node3D

@onready var sprite: Node3D = $Chicken
@onready var progress_bar: ProgressBar = $Sprite3D/SubViewport/ProgressBar


var health = 100

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func take_damage():
	if health >= 0:
		print("-10")
		health -= 10
		progress_bar.value -= 10
	else:
		queue_free()
