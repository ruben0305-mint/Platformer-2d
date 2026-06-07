extends TextureProgress


func _physics_process(_delta):
	value = get_tree().root.get_node("Game").get_node("Player").hp
