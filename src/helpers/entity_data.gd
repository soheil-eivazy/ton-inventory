class_name EntityData
extends Resource

@export var id: String
@export var type: WorldState.ENTITY_TYPE
@export var pos: Vector3


func new(t: WorldState.ENTITY_TYPE):
	type = t 
