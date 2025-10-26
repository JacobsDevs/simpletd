class_name MonsterLevelSet extends Resource

@export var monsters: Array[Monster]
@export var name: String

func monsters_count():
	return monsters.size()
