extends Entity

signal interacted(Entity)

@export var data: EntityData
@onready var interactee: Interactee = $Interactee

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	id = "door"
	interactee.activate.connect(open)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func open():
	interacted.emit(self)
