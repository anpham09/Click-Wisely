extends Area3D

var dialogue_resource = preload("res://scenes/plant_dialogue/plant.dialogue")
var plant_balloon_scene = preload("res://scenes/plant_dialogue/balloon.tscn")
@onready var paper_fwoosh: AudioStreamPlayer = $"../../../../ProtoController/PaperFwoosh"

var shown: bool = false


func _on_body_entered(body: Node3D) -> void:
	if body.name == "ProtoController" and not shown:
		shown = true
		paper_fwoosh.play()
		var balloon = plant_balloon_scene.instantiate()
		get_tree().current_scene.add_child(balloon)
		balloon.start(dialogue_resource, "start", [body])
