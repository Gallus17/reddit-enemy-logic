extends State

func _process(delta: float) -> void:
	#removed the need for the transition signal by setting it manualy
	if enemy.player_visible and enemy.has_seen == 1:
		#add play chase sound here
		state_machine.current_state = self
	else:
		state_machine.current_state = $"../patrol"


func _on_pathfinding_pause_timeout() -> void:
	#is used so it doesnt update unnessesaraly every frame
#   - adjust the wait time of the timer to update more or less.
#this Does NOT replace your timer with the tenacity but it was unclear what it did from the code you provided
	
	if enemy.has_seen == 1 and enemy.player_visible:
		makepath()
