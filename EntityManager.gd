class_name EntityManager extends Node

var entity_register: Dictionary[int, BaseEntity]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func register_new_entity(entity: BaseEntity):
	entity.id = generate_unique_id()
	entity_register[entity.id] = entity
	
func generate_unique_id():
	var id: int = randi_range(1000000000, 9999999999);
	print('generated id is ', id)
	while entity_register.has(id):
		print('duplicate found, repeating')
		id = randi_range(1000000000, 9999999999);
	return id

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
