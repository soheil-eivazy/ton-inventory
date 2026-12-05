class_name Entity
extends Node3D

@export var id: String = ""

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	assert(id != "")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
