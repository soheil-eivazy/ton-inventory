extends Entity

@onready var interactee: Interactee = $Interactee

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	interactee.activate.connect(pick_up)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
	
func pick_up() -> Entity:
	return self
