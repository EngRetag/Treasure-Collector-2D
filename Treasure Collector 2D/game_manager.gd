extends Node

signal score_changed(new_score: int)
signal lives_changed(new_lives: int)
signal keys_changed(new_keys: int)
signal game_over

const MAX_LIVES: int = 3
const MAX_KEYS: int = 3
const HEART_COST: int = 1000

var score: int = 0
var lives: int = MAX_LIVES
var keys: int = 0


# Called at the start of every level: full 3 hearts, while keeping score and keys
func reset_level_lives() -> void:
	lives = MAX_LIVES
	lives_changed.emit(lives)


# Called when starting a brand new run (Restart Game or Play Again)
func reset_game() -> void:
	score = 0
	lives = MAX_LIVES
	keys = 0
	score_changed.emit(score)
	lives_changed.emit(lives)
	keys_changed.emit(keys)


func add_score(points: int) -> void:
	score += points
	score_changed.emit(score)
	SoundManager.play_coin()


func add_key() -> void:
	keys = min(MAX_KEYS, keys + 1)
	keys_changed.emit(keys)
	SoundManager.play_key()


func can_buy_heart() -> bool:
	return score >= HEART_COST and lives < MAX_LIVES


func buy_heart() -> bool:
	if can_buy_heart():
		score -= HEART_COST
		lives += 1
		score_changed.emit(score)
		lives_changed.emit(lives)
		return true
	return false


func lose_life() -> void:
	lives = max(0, lives - 1)
	lives_changed.emit(lives)
	if lives <= 0:
		SoundManager.play_game_over()
		game_over.emit()
	else:
		SoundManager.play_hurt()
