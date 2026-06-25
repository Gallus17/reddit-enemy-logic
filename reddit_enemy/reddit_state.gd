extends Node
class_name State

@onready var enemy: CharacterBody2D = $"../.."
@onready var nav_agent: NavigationAgent2D = $"../../NavigationAgent2D"
@onready var state_machine: StateMachine = $"../"

func Enter():
	pass

func Exit():
	pass

func Update(_delta:float):
	pass

func Physics_Update(_delat: float):
	pass

#i moved make_path here so both patrol and chase can access it
func makepath():
	#i moved the state checks into here instead of checking has_seen in the body_entered/exited functions
	match state_machine.current_state.name:
		"chase":
			nav_agent.target_position = enemy.player.global_position
			
		"patrol":
			pass 
			#your patrol logic here
