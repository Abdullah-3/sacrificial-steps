extends Node

@onready var health: Label = %Health
@onready var hurt: AudioStreamPlayer = $hurt
@onready var add: AudioStreamPlayer = $add
@onready var lose: AudioStreamPlayer = $lose

var healthNum = 100

func add_health():
	healthNum+=10
	health.text = "Health : "+ str(healthNum)
	print(health)
	add.play()

func changeFontco():
	health.add_theme_color_override("font_color",Color.RED) 
	await get_tree().create_timer(1.0).timeout
	health.add_theme_color_override("font_color",Color.WHITE) 




func Remove_health():
	healthNum-=20
	health.text = "Health : "+ str(healthNum)
	changeFontco()
	hurt.play()
	
func _process(delta: float) -> void:
	if healthNum < 1:
		lose.play()
		await get_tree().create_timer(2.0).timeout
		get_tree().change_scene_to_file("res://scenes/mainMenu.tscn")
