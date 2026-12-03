extends Entity

signal picking_up(Entity)

@onready var interactee: Interactee = $Interactee

func _ready() -> void:
	id = "key"
	interactee.activate.connect(pick_up)
	
func pick_up():
	print("key pickup")
	picking_up.emit(self)
