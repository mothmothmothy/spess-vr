extends Node
@export var irl_head: XRController3D
@export var fake_head: Node3D
@export var angle_limit: float
var rad_limit: float

func _process(dt: float):
	process(dt)

func _ready():
	process_priority = -50
	rad_limit = deg_to_rad(angle_limit)
	process(0.1)
func process(delta: float):
	var rot = irl_head.global_basis.get_rotation_quaternion().get_euler() # by default YXZ so this should work
	rot = Vector3(clampf(rot.x,-rad_limit,rad_limit),rot.y,rot.z) # this seems to break shit
	#var quat = Quaternion.from_euler(rot)
	var pos = irl_head.global_position
	fake_head.global_position = pos
	fake_head.global_rotation = rot
