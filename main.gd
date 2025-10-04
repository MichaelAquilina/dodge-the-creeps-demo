extends Node

@export var mob_scene: PackedScene
var score: int


func _ready() -> void:
	$HUD/ScoreLabel.hide()
	$Player.hide()


func game_over() -> void:
	$GameOverMusic.play()
	$Music.stop()
	$ScoreTimer.stop()
	$MobTimer.stop()
	$HUD.show_game_over()


func new_game() -> void:
	score = 0
	$Music.play()
	$GameOverMusic.stop()
	$Player.show()
	$HUD/ScoreLabel.show()
	$HUD.update_score(score)
	$HUD.show_message("Get Ready!")
	$Player.start($StartPosition.position)
	$StartTimer.start()


func _on_mob_timer_timeout() -> void:
	# Difficulty scaling based on score
	if randi() % 100 > score:
		return

	var mob = mob_scene.instantiate()
	var mob_spawn_location = $MobPath/MobSpawnLocation
	mob_spawn_location.progress_ratio = randf()

	mob.position = mob_spawn_location.position
	var rotation = mob_spawn_location.rotation + PI / 2
	rotation += randf_range(-PI / 4, PI / 4)
	mob.rotation = rotation

	var velocity = Vector2(randf_range(150, 250), 0.0)
	mob.linear_velocity = velocity.rotated(rotation)

	add_child(mob)


func _on_score_timer_timeout() -> void:
	score += 1
	$HUD.update_score(score)


func _on_start_timer_timeout() -> void:
	$MobTimer.start()
	$ScoreTimer.start()
