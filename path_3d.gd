extends Path3D

@export var pathfollow3d: PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func current_path():
	var current = "Current Paths are: " + str(get_children())
	var paths = get_children()
	return current 
	
func new_path():
	var new_path = pathfollow3d.instantiate()
	print("new path init")
	add_child(new_path)
	
