extends RigidBody2D


enum states {idle,attack,death}
var state: states = states.idle
var speed = 500
var player
var hp = 1

func _physics_process(delta: float) -> void:
	if linear_velocity.x > 0:
		$CircusElivRat.flip_h = false
	elif linear_velocity.x < 0:
		$CircusElivRat.flip_h = true
	match state:
		states.idle:
				linear_velocity.x = speed
		states.attack:
			var pos = player.position
			var direction = to_local(player.global_position+Vector2(0,-35)).normalized()
			linear_velocity.x = 180 * direction.x 


func damage():
	queue_free()
	
func _on_timer_timeout() -> void:
	speed = -speed

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "player":
		player = body
		state = states.attack


func _on_area_2d_2_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	if body.has_method('damage') and not self:
		body.damage(100)
