extends CharacterBody2D


@onready var ray_cast: RayCast2D = $RayCast2D

var has_seen = 0 #this is being used as a quick check for if the player is in the range
var player_visible = false #this is being used as a quick referance for the ray_cast
var player: CharacterBody2D

#moved move speed var to the enemy script
var speed = 1800

func _ready() -> void:
	player = GlobalData.player_node #this is how i referance my player, alter it for your game.
	
	
@warning_ignore("unused_parameter")
func _process(delta: float) -> void:
	#seperate the area logic from the ray_cast logic
#    - the ray needs to update every frame (or every couple) instead of just when the player enters the range
	#print(player_visible, has_seen)
	ray_cast.target_position = to_local(GlobalData.player_node.global_position)
	
	#check what its colliding with
	print(ray_cast.get_collider())
	if ray_cast.get_collider() != GlobalData.player_node and ray_cast.get_collider() != null:
		player_visible = false
	else:
		player_visible = true
		
	
	#calculate nav_agent path
	var nav_point_direction = to_local($NavigationAgent2D.get_next_path_position()).normalized()
	velocity = nav_point_direction * speed * delta
	
	move_and_slide()

#i moved these functions to the enemy script to reduce cross-script referances
		
func _on_area_2d_body_exited(body: Node2D) -> void:
	if body == player:
		has_seen = 0


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body == player:
		has_seen = 1
