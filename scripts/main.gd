extends Control

# Game state variables
var resources: float = 0.0
var click_power: float = 1.0
var passive_income: float = 0.0
var upgrade_level: int = 0
var upgrade_cost: float = 10.0

# UI references
@onready var resource_display: Label = $UI/ResourceDisplay
@onready var per_second_label: Label = $UI/PerSecondLabel
@onready var upgrade_button: Button = $UI/UpgradeButton
@onready var click_button: Button = $UI/ClickButton

func _ready() -> void:
	update_ui()

func _process(delta: float) -> void:
	# Apply passive income
	if passive_income > 0:
		resources += passive_income * delta
		update_ui()

func _on_click_button_pressed() -> void:
	resources += click_power
	update_ui()
	
	# Visual feedback
	var tween = create_tween()
	tween.tween_property(click_button, "scale", Vector2(1.1, 1.1), 0.1)
	tween.tween_property(click_button, "scale", Vector2(1.0, 1.0), 0.1)

func _on_upgrade_button_pressed() -> void:
	if resources >= upgrade_cost:
		resources -= upgrade_cost
		upgrade_level += 1
		passive_income += 1.0
		click_power += 0.5
		upgrade_cost *= 1.5
		update_ui()
		
		# Visual feedback
		var tween = create_tween()
		tween.tween_property(upgrade_button, "modulate", Color(0.5, 1.0, 0.5), 0.1)
		tween.tween_property(upgrade_button, "modulate", Color(1.0, 1.0, 1.0), 0.2)

func update_ui() -> void:
	resource_display.text = "Resources: %d" % int(resources)
	per_second_label.text = "Per Second: %.1f" % passive_income
	upgrade_button.text = "Upgrade (Cost: %d)" % int(upgrade_cost)
	upgrade_button.disabled = resources < upgrade_cost
