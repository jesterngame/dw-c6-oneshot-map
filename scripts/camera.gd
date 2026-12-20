extends Camera2D

var _target_zoom: float  = 1.0
const MIN_ZOOM: float = 0.3
const MAX_ZOOM: float = 1.4
const ZOOM_INCREMENT: float = 0.1

const ZOOM_RATE: float = 8.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_camera_limits()

func set_camera_limits() -> void:
	var rect: Rect2 = $"../Map".get_rect()
	
	# Convert local corners to global coordinates (accounts for position & scale)
	var top_left: Vector2 = $"../Map".to_global(rect.position)
	var bottom_right: Vector2 = $"../Map".to_global(rect.end)
	
	# Apply to Camera2D limits (limits expect integers)
	limit_left = int(top_left.x)
	limit_top = int(top_left.y)
	limit_right = int(bottom_right.x)
	limit_bottom = int(bottom_right.y)
	
func _input(event) -> void:
	if event is InputEventMouseButton:
		if event.is_pressed():
			if event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
				zoom_in()
			if event.button_index == MOUSE_BUTTON_WHEEL_UP:
				zoom_out()
	if event is InputEventMouseMotion:
		if event.button_mask == MOUSE_BUTTON_MASK_MIDDLE:
			position -= event.relative / zoom


func zoom_in() -> void:
	_target_zoom = max(_target_zoom - ZOOM_INCREMENT, MIN_ZOOM)
	set_physics_process(true)

func zoom_out() -> void:
	_target_zoom = min(_target_zoom + ZOOM_INCREMENT, MAX_ZOOM)
	set_physics_process(true)

func _physics_process(delta: float) -> void:
	zoom = lerp(
		zoom,
		_target_zoom * Vector2.ONE,
		ZOOM_RATE * delta
	)
	set_physics_process(
		not is_equal_approx(zoom.x, _target_zoom)
	)
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass
