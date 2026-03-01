#region Variáveis

//Variáveis de movimento
velH = 0
mVelH = 2
velV = 0
mVelV = 3.5
grav = 0.2

//Variáveis de colisão
chao = false

//Variáveis de input
right = 0
left = 0
jump = 0

#endregion

#region Movimentação Player

//Função responsável por pegar os inputs do teclado para o jogo
input = function()
{
	
	if (global.fase == 6)
	{
		//Movimentação teclado
		right = keyboard_check(ord("F"))
		left = keyboard_check(ord("B"))
		jump = keyboard_check_pressed(ord("L"))
	}
	if (global.fase != 6)
	{
		//Movimentação teclado
		right = keyboard_check(ord("D"))
		left = keyboard_check(ord("A"))
		jump = keyboard_check_pressed(ord("W")) or keyboard_check_pressed(vk_space)
	}
}

//Função responsável pela movimentação do player
movimento = function()
{

	velH = (right - left) * mVelH
	//x += velH
	
	//Gravidade do player
	if(!chao)
	{
		velV += grav
	
		//Não "grudar" na parede
		var na_parede = place_meeting(x+1,y,obj_parede) || place_meeting(x-1,y,obj_parede);
		
		if(na_parede && velV > 0)
		{
			velV = min(velV, 3); // controla a velocidade da queda
		}
	}
	else
	{
		velV = 0
		y = round(y)
		
		if (jump)
		{
			velV = -mVelV
			audio_play_sound(snd_jump,1,0,1,0,choose(1,0.5,2))
		}
	}
	
	move_and_collide(velH, velV, obj_parede,12)
}

EstouChao = function()
{
	//Verifica se o player está tocando no chão
	chao = place_meeting(x,y+1, obj_parede)
}
Olhar = function()
{
	//Função que faz o player olhar para onde você ta andando
	if (obj_player.image_yscale == 1)
	{
		if (left)
		{
			image_xscale = 1
		}
		if (right)
		{
			image_xscale = -1
		}
	}

	if (obj_player.image_yscale == 0.5)
	{
		if (left)
		{
			image_xscale = 0.5
		}
		if (right)
		{
			image_xscale = -0.5
		}
	}
}

Particulas = function()
{
	//Função responsavel por fazer as particulas no "pé" do player
	if (right)
	{
		instance_create_layer(x - 10,y,"Jogadores", obj_particulaPlayer)
	}
	else if (left)
	{
		instance_create_layer(x + 10,y, "Jogadores", obj_particulaPlayer)
	}
}
