extends Node
class_name BPMReporter


var song_position_in_beats = 0
var last_reported_beat = 0

var bpm = 1
var song_position = 0


@export var currentmusic: AudioStreamPlayer

signal beat(pos)
signal change_bpm(_bpm,_pitch)




func load_mus(what:String) -> void:
	currentmusic = get_node(what)
	currentmusic.play()
	
	if currentmusic != null and currentmusic.stream != null:
		if currentmusic.stream is AudioStreamSynchronized:
			bpm = currentmusic.stream.get_sync_stream(0).get_bpm()
		else:
			bpm = currentmusic.stream.get_bpm()
	change_bpm.emit(bpm, currentmusic.pitch_scale)


func _process(_delta: float) -> void :
	if currentmusic != null and currentmusic.stream != null:
		song_position = currentmusic.get_playback_position() + AudioServer.get_time_since_last_mix()
		song_position -= AudioServer.get_output_latency()
		song_position_in_beats = song_position / (60 / bpm)
		song_position_in_beats += 0.5
		report_beat()


func report_beat():
	if currentmusic != null and currentmusic.stream != null:
		if !currentmusic.stream_paused:
			if last_reported_beat != round(song_position_in_beats):
				last_reported_beat = round(song_position_in_beats)
				beat.emit(song_position_in_beats)
