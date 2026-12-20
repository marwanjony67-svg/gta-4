# GTA-4 Low Edition (original prototype)

**Version:** 0.1.0-low  
**Engine:** Godot 4  
**Code:** GDScript + the repository's existing C++ GDExtension  
**Targets:** Windows/Linux PC and Raspberry Pi 5 (experimental)

This is a lightweight, original open-world driving prototype inspired by the broad genre of city sandbox games. It is **not** Rockstar's Grand Theft Auto IV, and it contains no GTA IV game files, maps, characters, music, logos, or proprietary code.

## Low Edition goals

- Small test district instead of a huge streamed city
- Simple materials and low-poly original models
- Short view distance and limited background NPCs
- No real-time shadows or costly screen-space effects
- 1280x720 target on PC; lower internal 3D scale can be used on Raspberry Pi 5
- Keyboard/controller driving prototype
- FPS and frame-time display added by the main project

## Renderer

Use Godot 4's **Compatibility** renderer for the broadest low-end support. It uses desktop OpenGL on supported PCs and OpenGL ES on supported mobile/embedded targets. Raspberry Pi 5 support depends on its OS image, Mesa drivers, and Godot build. Do not assume a fixed FPS.

In the project's `project.godot`, set:

```ini
[rendering]
renderer/rendering_method="gl_compatibility"
renderer/rendering_method.mobile="gl_compatibility"
```

The Compatibility renderer is not the same as a guaranteed OpenGL ES 3.1 renderer; check the actual runtime driver/API on the device.

## Apply the low profile

1. Copy `low_settings.gd` into the Godot project.
2. Add it as an Autoload named `LowSettings`, or call `apply_to_viewport(get_viewport())` from your main scene.
3. Keep textures small (512 px or less for most props), use simple collision shapes, and limit active NPCs.
4. Test on the target hardware and adjust the 3D scale if frame time is too high.

## Current status

This folder adds the Low Edition configuration and setup guide. It does **not** claim that a complete GTA-like game, vehicle physics, city, or Raspberry Pi build is finished.
