extends CharacterBody2D

@export var speed := 100

@export var inv: Inv

var player_state := "idle"
var last_dir := Vector2.DOWN

func _physics_process(delta):
	var direction = Input.get_vector("left", "right", "up", "down")

	if direction == Vector2.ZERO:
		player_state = "idle"
	else:
		player_state = "walking"
		last_dir = direction

	velocity = direction * speed
	move_and_slide()

	play_anim(direction)

func play_anim(dir):
	# ================= IDLE =================
	if player_state == "idle":
		$AnimatedSprite2D.play("idle")
	# ================= WALKING =================
	elif player_state == "walking":
		if dir.x > 0.5 and dir.y < -0.5:
			$AnimatedSprite2D.play("ne.walk")
		elif dir.x > 0.5 and dir.y > 0.5:
			$AnimatedSprite2D.play("se.walk")
		elif dir.x < -0.5 and dir.y < -0.5:
			$AnimatedSprite2D.play("nw.walk")
		elif dir.x < -0.5 and dir.y > 0.5:
			$AnimatedSprite2D.play("sw.walk")
		elif dir.y < 0:
			$AnimatedSprite2D.play("n.walk")
		elif dir.x > 0:
			$AnimatedSprite2D.play("e.walk")
		elif dir.y > 0:
			$AnimatedSprite2D.play("s.walk")
		elif dir.x < 0:
			$AnimatedSprite2D.play("w.walk")

func player():
	pass

func collect(item):
	if inv:
		inv.insert(item)
	else:
		print("ERROR: Inventory belum di-assign ke player")
