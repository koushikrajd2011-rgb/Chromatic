extends CharacterBody2D

const SPEED = 250.0

@onready var attack_area = $AttackArea
@onready var sword_visual = $SwordVisual
@onready var brush = $Brush

var can_attack = true
var facing = Vector2.RIGHT
var using_brush = false

func _ready():
	sword_visual.visible = false
	attack_area.monitoring = false

func _physics_process(delta):
	var direction = Input.get_vector(
		"ui_left",
		"ui_right",
		"ui_up",
        "ui_down"
	)

	if direction != Vector2.ZERO:
		facing = direction.normalized()

	attack_area.position = facing * 35
	sword_visual.position = facing * 10
	sword_visual.rotation = facing.angle()
	brush.position = facing * 25

	velocity = direction * SPEED
	move_and_slide()

	if Input.is_action_just_pressed("switch_blade"):
		using_brush = false
		print("Ink Blade selected!")

	if Input.is_action_just_pressed("switch_brush"):
		using_brush = true
		print("Paintbrush selected!")

	if Input.is_action_just_pressed("attack") and can_attack and not using_brush:
		attack()

func attack():
	can_attack = false
	sword_visual.visible = true
	attack_area.monitoring = true

	await get_tree().create_timer(0.2).timeout

	sword_visual.visible = false
	attack_area.monitoring = false

	await get_tree().create_timer(0.3).timeout
	can_attack = true
