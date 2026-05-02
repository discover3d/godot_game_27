extends Node3D

@onready
var armature = $RootNode/Armature/Skeleton3D;
var time:float = 0
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	time += delta
	armature.set_bone_pose_rotation(armature.find_bone("earth"), Quaternion.from_euler(Vector3(0, time * 0.125, 0)))
	pass
