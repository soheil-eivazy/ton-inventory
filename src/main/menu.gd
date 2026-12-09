extends Control

signal chosen_item(id: String)

@onready var v_box_container: VBoxContainer = $VBoxContainer

func prepare_buttons(id_list: Array[String]):
	var b_list = v_box_container.get_children()
	for b in b_list:
		b.queue_free()
	
	for i in len(id_list):
		var button := Button.new()
		button.text = id_list[i]
		v_box_container.add_child(button)
		button.pressed.connect(button_click.bind(id_list[i]))
		print("create")
			
func button_click(id: String):
	print("button.text: ", id)
	chosen_item.emit(id)
	
	
