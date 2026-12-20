extends Node
## Lightweight runtime settings for the original Low Edition prototype.
## Attach as an Autoload named "LowSettings", then call apply_to_viewport().

@export_range(0.5, 1.0, 0.05) var internal_3d_scale: float = 0.7

func apply_to_viewport(target: Viewport) -> void:
	if target == null:
		return

	target.msaa_3d = Viewport.MSAA_DISABLED
	target.screen_space_aa = Viewport.SCREEN_SPACE_AA_DISABLED
	target.use_taa = false
	target.scaling_3d_mode = Viewport.SCALING_3D_MODE_BILINEAR
	target.scaling_3d_scale = clampf(internal_3d_scale, 0.5, 1.0)

	# These are project-wide quality preferences. The Compatibility renderer
	# should also be selected in project.godot before the game starts.
	ProjectSettings.set_setting("rendering/lights_and_shadows/directional_shadow/size", 1024)
