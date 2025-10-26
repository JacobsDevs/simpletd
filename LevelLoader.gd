extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func build_level_one() -> Level:
	var level = Level.new()
	var tiles = [Vector2i(1, 1), Vector2i(4, 1), Vector2i(9, 9)]
	for x in range(10):
		for y in range(10):
			var tile = Tile.new()
			tile.map_coords = Vector2i(x, y)
			tile.texture_coords = tiles[randi_range(0, 2)]
			level.tile_map[Vector2i(x, y)] = tile
	return level
			

func get_level_map() -> Dictionary[Vector2i, Tile]:
	var level = build_level_one()
	return level.tile_map
