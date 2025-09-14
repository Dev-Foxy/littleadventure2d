extends Node

var player : PlayerController
var playeOriginalPos

signal gameOver()

func PlayerEnteredResetArea():
	player.position = playeOriginalPos

func SpawnVFX(vfxToSpawn: Resource, position : Vector2):
	var vfxInstance = vfxToSpawn.instantiate()
	vfxInstance.global_position = position
	get_tree().get_root().get_node("Root").add_child(vfxInstance)
	
	return vfxInstance

func PlayerIsDead():
	emit_signal("gameOver")

func PlayerEnteredEndDoor():
	player.SwithStateToUncontrollable()
	emit_signal("gameOver")
	
