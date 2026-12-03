extends Node3D

@onready var lamp: Entity = $Lamp
@onready var lamp_2: Entity = $Lamp2
@onready var door: Entity = $Door
@onready var key: Entity = $Key

func _ready() -> void:
	door.interacted.connect(interacted)
	key.picking_up.connect(picking_up)


func picking_up(entity: Entity):
	Inventory.add(entity.id)
	entity.queue_free()
	print(Inventory.items)

func interacted(entity: Entity):
	print(entity)
