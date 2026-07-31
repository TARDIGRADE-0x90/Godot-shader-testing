extends Node
class_name ShaderSetter

const ERR_SHADER_NIL: String = "ERROR :: HitFlashHandler.gd - attempting to access unset material"
const FLASH_COLOR: String = "flash_color"
const FLASH_INTENSITY: String = "flash_intensity"

const NIL_COLOR := Color(0, 0, 0)
const NIL_INTENSITY: float = 0.0

@export var Duration: float
@export var Paintable: CanvasItem
@export var FlashTimer: Timer
@export var FlashColor: Color = Color(1, 1, 1, 1)
@export var FlashIntensity: float = 0.0

var shaders_present: bool = false
var flash_tweak: float = 1.0

func _ready() -> void:
	initialize_flash_timer()
	assign_flash_data()
	#trigger_flash()
	#FlashTimer.start()

func trigger_flash() -> void:
	assign_flash_data(FlashColor, FlashIntensity)

func initialize_flash_timer() -> void:
	FlashTimer.set_wait_time(Duration)
	FlashTimer.set_one_shot(true)
	FlashTimer.timeout.connect(assign_flash_data)

func assign_flash_data(color: Color = NIL_COLOR, strength: float = NIL_INTENSITY) -> void:
	if has_shader_material(Paintable):
		Paintable.material.set_shader_parameter(FLASH_COLOR, color)
		Paintable.material.set_shader_parameter(FLASH_INTENSITY, strength)

func has_shader_material(paintable: CanvasItem) -> bool:
	if paintable.material: #confirm a material has been set
		if is_instance_of(paintable.material, ShaderMaterial):
			shaders_present = true
			return true
	
	assert(shaders_present, ERR_SHADER_NIL)
	return false
