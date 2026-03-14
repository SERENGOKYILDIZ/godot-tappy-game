extends Node

const GAME = preload("uid://da6c1c0f4pqcm")
const MAIN = preload("uid://bjli8sfw4hk6w")
const SIMPLE_CHANGE = preload("uid://cddqr7bxohlyj")
const COMPLEX_CHANGE = preload("uid://mo6jgmp0vjqx")

var next_scene: PackedScene
var cx: ComplexChange

func _ready() -> void:
	cx = COMPLEX_CHANGE.instantiate()
	add_child(cx)

func change_to_next() -> void:
	if next_scene:
		get_tree().change_scene_to_packed(next_scene)
		
func start_transition(to_scene: PackedScene) -> void:
	next_scene = to_scene
	cx.play_anim()

func load_main_scene() -> void:
	start_transition(MAIN)
	# Bunlar SimpleChange içindi
	#next_scene = MAIN
	#get_tree().change_scene_to_packed(SIMPLE_CHANGE)
	
func load_game_scene() -> void:
	start_transition(GAME)
	# Bunlar SimpleChange içindi
	#next_scene = GAME
	#get_tree().change_scene_to_packed(SIMPLE_CHANGE)
