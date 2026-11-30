extends StaticBody2D

@onready var interactable = $Interactable
@onready var sprite_2d = $Sprite2D
@onready var sfx_pickup: AudioStreamPlayer2D = get_tree().get_first_node_in_group("sfx_pickup")

func _ready():
	interactable.interact = _on_interact

func _on_interact():
	if !%Player.key_acquired and get_parent().name == "Key":
		%Player.key_acquired = true
		sfx_pickup.play()
		get_parent().queue_free()
		get_tree().get_first_node_in_group("DoorTitle").interact_name = "Press F to open"
	elif %Player.key_acquired and get_parent().name == "Door":
		for child in get_parent().get_children():
			child.queue_free()
		get_parent().queue_free()
	else:
		pass

func _on_interactable_area_entered(_area):
	pass

func _on_interactable_area_exited(_area):
	pass
