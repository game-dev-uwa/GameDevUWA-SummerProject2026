extends TextureProgressBar


@export var O2_MAXIMUM: float = 100.0
@export var O2_DRAIN_RATE: float = 10.0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# Initialise current value and oxygen bar to the maximum
	value = O2_MAXIMUM


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# Deplete oxygen by the drain rate every second
	if value > 0.0:
		# Do not reduce oxygen below the minimum
		value = max(value - delta * O2_DRAIN_RATE, 0.0)
