extends Node3D

@onready var path = $Path3D
@export var enemy: PackedScene
@onready var timer: Timer = $Timer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func spawn_enemy():
	path.new_path()


func _on_timer_timeout() -> void:
	print("Spawning Enemy")
	spawn_enemy()
