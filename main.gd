extends Node3D

func _on_start_xr_xr_failed_to_initialize():
	print("start xr failed")
	$XROrigin3D/XRSimulator.enabled = true
	#Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

#func _process(delta):
#	print($VideoScreen/SubViewport/Control/VideoStreamPlayer.stream_position)


func _on_xr_controller_3d_right_button_pressed(name: String) -> void:
	if name == "ax_button":
		$MeshPaused.visible = not $MeshPaused.visible
		$SubViewport/ColorRect/VideoStreamPlayer.paused = $MeshPaused.visible
	
