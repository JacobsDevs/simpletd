class_name Monster extends BaseEntity

@export var location: Vector2i
@export var texture: Texture2D


func _init(monster_data: Monster):
	self.location = monster_data.location
	self.texture = monster_data.texture
