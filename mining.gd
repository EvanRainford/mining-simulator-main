extends Node3D
var stone := 0
var hits_left := 3
var player: CharacterBody3D
var rock: StaticBody3D
var counter: Label
func _ready() -> void:
    player = get_parent().get_node("Player")
    var hud := CanvasLayer.new()
    add_child(hud)
    counter = Label.new()
    counter.position = Vector2(20, 20)
    counter.add_theme_font_size_override("font_size", 28)
    counter.text = "Stone: 0 | Move close, then press Space or click three times"
    hud.add_child(counter)
    rock = StaticBody3D.new()
    rock.position = Vector3(3, 0.75, 0)
    add_child(rock)
    var visual := MeshInstance3D.new()
    visual.mesh = BoxMesh.new()
    rock.add_child(visual)
    var collision := CollisionShape3D.new()
    collision.shape = BoxShape3D.new()
    rock.add_child(collision)
    rock.input_event.connect(_on_rock_input)
func _on_rock_input(_camera: Camera3D, event: InputEvent, _position: Vector3, _normal: Vector3, _shape_idx: int) -> void:
    if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
        mine_rock()
func _process(_delta: float) -> void:
    if Input.is_action_just_pressed("ui_accept") and is_instance_valid(rock):
        mine_rock()
func mine_rock() -> void:
    if player.global_position.distance_to(rock.global_position) > 5.0:
        counter.text = "Move closer to the rock"
        return
    hits_left -= 1
    counter.text = "Hits left: " + str(hits_left)
    if hits_left <= 0:
        stone += 1
        counter.text = "Stone: " + str(stone)
        rock.queue_free()