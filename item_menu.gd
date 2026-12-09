extends Control


signal chosen(id: String)
@onready var v_box_container: VBoxContainer = $VBoxContainer
@onready var base: Button = $VBoxContainer/Base


func prepare_buttons(id_list: Array[String]):
	#mouse_behavior_recursive = Control.MOUSE_BEHAVIOR_ENABLED
	mouse_filter = Control.MOUSE_FILTER_STOP
	var b_list = v_box_container.get_children()
	for b in b_list:
		b.queue_free()
	
	#print("len(b_list): ", len(b_list))
	for i in len(id_list):
		#print("i: ", i)
		#if i < len(b_list):
			#b_list[i].text = id_list[i]
			#b_list[i].pressed.connect(button_click.bind(id_list[i]))
			#print("update")
		#else:
			var button := Button.new()
			button.text = id_list[i]
			v_box_container.add_child(button)
			#button.pressed.connect(button_click.bind(id_list[i]))
			button.pressed.connect(on_btn_pressed)
			print("create")
			
func button_click(text: String):
	print("button.text: ", text)
	chosen.emit(text)
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	
func on_btn_pressed():
	print("clicked")
