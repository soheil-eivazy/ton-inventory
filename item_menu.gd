extends Control


signal chosen(id: String)
@onready var v_box_container: VBoxContainer = $VBoxContainer


func prepare_buttons(id_list: Array[String]):
	var b_list = v_box_container.get_children()
	for i in len(id_list):
		if len(b_list) < i:
			b_list[i].text = id_list[i]
		else:
			var button := Button.new()
			button.text = id_list[i]
			v_box_container.add_child(button)
			button.pressed.connect(button_click)
			
func button_click(button: Button):
	chosen.emit(button.id)
	
