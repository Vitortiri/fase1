extends Area2D

@export var id_do_esconderijo : int = 1

var jogador_perto : bool = false

func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body):
	if body.name == "Player":
		jogador_perto = true

func _on_body_exited(body):
	if body.name == "Player":
		jogador_perto = false

func _process(_delta):
	if jogador_perto and Input.is_action_just_pressed("ui_accept"): 
		enviar_interacao()

func enviar_interacao():
	get_parent().get_parent().jogador_interagiu(id_do_esconderijo)
