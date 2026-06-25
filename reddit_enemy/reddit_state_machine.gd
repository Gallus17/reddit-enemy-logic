extends Node 
class_name StateMachine

@export var initial_state : State

var current_state : State

var states : Dictionary = {}
@onready var nav_agent: NavigationAgent2D = $"../NavigationAgent2D"
@onready var enemy: CharacterBody2D = $".."

func _ready():
	for child in get_children():
		if child is State:
			states[child.name.to_lower()] = child

	if initial_state:
		initial_state.Enter()
		current_state = initial_state

func _process(delta):
	if current_state:
		current_state.Update(delta)

func _physics_process(delta):
	if current_state:
		current_state.Physics_Update(delta)
