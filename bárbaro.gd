extends CharacterBody2D
var velocitat: float = 500
var direccio: Vector2 = Vector2(0,0)

var punts := 0
@onready var label = $"../Label"

func _process(delta: float) -> void:
	direccio = Input.get_vector("esquerra", "Dreta", "amunt", "baix")
	velocity = direccio * velocitat
	
	move_and_slide()

func suma_punts(valor):
	punts += valor
	
	if punts >= 50:
		label.text = "🎉 MOLT BÉ! T'HAS PASSAT EL JOC!"
		label.add_theme_font_size_override("font_size", 64)
	else:
		label.text = "Punts: " + str(punts)
