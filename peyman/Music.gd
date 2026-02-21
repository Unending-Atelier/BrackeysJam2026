extends AudioStreamPlayer 

@export var _duration : float = 1  
var _tween : Tween
 
func _ready() -> void:
	#bus = "Music"
	set_linear_volume(0)
	process_mode = Node.PROCESS_MODE_ALWAYS
 
func set_linear_volume(linear_volume : float) -> void:
	volume_db = linear_to_db(linear_volume) 
 
func _fade_volume(target_volume: float, duration : float = _duration) -> Signal:
	if _tween && _tween.is_running():
		_tween.kill()
	_tween = create_tween()
	_tween.tween_method(set_linear_volume, db_to_linear(volume_db) , target_volume, duration)
	return _tween.finished
 
func play_track(track : AudioStream, target_vol: float = 0.5) -> Signal:
	if playing:
		if stream == track:
			return  _fade_volume(target_vol, _duration)
		await _fade_volume(0, _duration)
	stream = track
	play()
	return _fade_volume(target_vol, _duration)
 
func fade_out(duration : float = _duration) -> void:
	await _fade_volume(0, duration) 
	stop()
	stream = null
