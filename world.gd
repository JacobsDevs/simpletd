extends Node2D

@onready var tile_map_layer: TileMapLayer = $TileMapLayer
@onready var level_loader: Node = $LevelLoader

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var level: Dictionary[Vector2i, Tile] = level_loader.get_level_map() 
	for x in range(10):
		for y in range(10):
			tile_map_layer.set_cell(Vector2i(x, y), 0, level[Vector2i(x, y)].texture_coords)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
