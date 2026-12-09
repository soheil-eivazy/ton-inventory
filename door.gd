extends Entity

signal interacted(Entity)

@export var data: EntityData
@onready var interactee: Interactee = $Interactee

var the_key = "key"
var is_open = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	id = "door"
	interactee.activate.connect(open)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if is_open and global_position.y < 4:
		global_position.y += 0.1
		

func open():
	interacted.emit(self)

func check_key(id: String):
	if id == the_key:
		data.type = WorldState.ENTITY_TYPE.INTERACTABLE
		is_open = true
	
