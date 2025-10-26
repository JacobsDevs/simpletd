extends Node

@onready var entity_manager: EntityManager = $".."


var living_monsters: Array[int];
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var level_monsters = preload("res://Resources/Levels/Level1MonsterSet.tres").instantiate()
	level_monsters.instantiate()
	print(level_monsters.name)
	print(level_monsters.monsters)
	
func spawn_monster(monster_data: Monster):
	var monster = Monster.new(monster_data)
	monster.load_monster(monster_data)
	entity_manager.register_new_entity(monster)
	print('Created ', monster)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
