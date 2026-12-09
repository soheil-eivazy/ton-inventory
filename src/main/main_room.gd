extends Node3D

@onready var lamp: Entity = $Lamp
@onready var lamp_2: Entity = $Lamp2
@onready var door: Entity = $Door
@onready var key: Entity = $Key
@onready var menu: Control = $CanvasLayer2/Menu

var obj_interacted: Entity = null

func _ready() -> void:
	door.interacted.connect(interacted)
	key.picking_up.connect(picking_up)
	menu.chosen_item.connect(check_item)
	stop_menu()

func picking_up(entity: Entity):
	Inventory.add(entity.id)
	entity.queue_free()
	print(Inventory.items)

func interacted(entity: Entity):
	obj_interacted = entity
	show_menu()
	print(entity)

func check_item(id: String):
	if obj_interacted == null:
		return
	
	obj_interacted.check_key(id)
	obj_interacted = null
	stop_menu()
	

func show_menu():
	menu.visible = true
	menu.prepare_buttons(Inventory.items)
	menu.mouse_filter = Control.MOUSE_FILTER_STOP
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	
func stop_menu():
	menu.visible = false
	menu.mouse_filter = Control.MOUSE_FILTER_PASS
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
