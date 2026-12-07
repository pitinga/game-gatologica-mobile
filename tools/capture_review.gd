extends SceneTree
## Actual puzzle and help screens, using isolated runner user data.
const MAIN := preload("res://scenes/main.tscn")

func _initialize() -> void:
	call_deferred("_capture")

func _capture() -> void:
	var out := OS.get_environment("REVIEW_SHOT_OUT")
	if out.is_empty() or DirAccess.make_dir_recursive_absolute(out) != OK:
		quit(2)
		return
	var app: Node2D = MAIN.instantiate()
	root.add_child(app)
	await process_frame
	for level in ["easy", "medium", "hard"]:
		app.selected_level = level
		if level != "easy":
			app._start_new_game(level)
		if app.puzzle.is_empty() or app.current_level != level:
			push_error("Expected puzzle unavailable: " + level)
			quit(3)
			return
		if not await _save(app, out, level):
			quit(4)
			return
	app.help_open = true
	if not await _save(app, out, "help"):
		quit(4)
		return
	app.queue_free()
	await process_frame
	quit(0)

func _save(app: Node2D, out: String, label: String) -> bool:
	app.queue_redraw()
	await process_frame
	await process_frame
	await RenderingServer.frame_post_draw
	var img := root.get_texture().get_image()
	return not img.is_empty() and img.get_width() >= 360 and img.get_height() >= 640 and img.save_png(out.path_join(label + ".png")) == OK
