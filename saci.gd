extends Node2D # (Ou o tipo do seu nó principal)

var esconderijo_correto : int = 0
var puzzle_ativo : bool = false

func _ready():
	iniciar_puzzle()

func iniciar_puzzle():
	puzzle_ativo = true
	sortear_esconderijo()

func sortear_esconderijo():
	esconderijo_correto = randi_range(1, 4)
	print("DEBUG -> O Saci escondeu o cachimbo no ID: ", esconderijo_correto)

func jogador_interagiu(id_escolhido):
	if not puzzle_ativo:
		return
		
	if id_escolhido == esconderijo_correto:
		print("Sucesso! Você achou o cachimbo!")
		puzzle_ativo = false
		liberar_saida()
	else:
		print("Não tem nada aqui... O Saci mudou de lugar!")
		sortear_esconderijo() 

func liberar_saida():
	print("Portão aberto! O puzzle terminou.")
	# Aqui depois faremos a sua porta abrir
