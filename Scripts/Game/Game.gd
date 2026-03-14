extends Node

const PIPES = preload("uid://bd7d3ox84thh1")

@onready var pipes_hodler: Node = $PipesHodler
@onready var upper_spawn: Marker2D = $UpperSpawn
@onready var lower_spawn: Marker2D = $LowerSpawn
@onready var spawn_timer: Timer = $SpawnTimer

func _ready() -> void:
	spawn_timer.timeout.connect(spawn_pipes)

func spawn_pipes() -> void:
	var y_pos = randf_range(
		upper_spawn.position.y, 
		lower_spawn.position.y
		)
	var new_pipes = PIPES.instantiate()
	new_pipes.position = Vector2(
		upper_spawn.position.x, 
		y_pos
		)
	pipes_hodler.add_child(new_pipes)
