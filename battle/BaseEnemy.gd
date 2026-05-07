extends Resource

@export var name: String = "Enemy"
@export var texture: Texture = null
@export var health: int = 30
@export var damage: int = 20

@export var idle_frames: SpriteFrames = null
@export var walk_frames: SpriteFrames = null
@export var hit_frames: SpriteFrames = null
@export var death_frames: SpriteFrames = null
@export var attack_frames: SpriteFrames = null

@export var animation_speed: float = 5.0  # FPS для анимации
