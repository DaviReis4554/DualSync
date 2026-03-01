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
	if (global.fase == 1)
	{
		right = keyboard_check(ord("A"))
		left = keyboard_check(ord("D"))
		jump = keyboard_check_pressed(ord("W")) or keyboard_check_pressed(vk_space)
	}
	if (global.fase == 2)
	{
		right = keyboard_check(ord("A"))
		left = keyboard_check(ord("D"))
		jump = keyboard_check_pressed(ord("W")) or keyboard_check_pressed(vk_space)
	}
	if (global.fase == 3)
	{
		right = keyboard_check(ord("A"))
		left = keyboard_check(ord("D"))
		jump = keyboard_check_pressed(ord("W")) or keyboard_check_pressed(vk_space)
	}
	
	if (global.fase == 4)
	{
		right = keyboard_check(vk_right)
		left = keyboard_check(vk_left)
		jump = keyboard_check(vk_up)
	}
	if (global.fase == 5)
	{
		right = keyboard_check(vk_right)
		left = keyboard_check(vk_left)
		jump = keyboard_check(vk_up)
	}
	
	if (global.fase == 6)
	{
		right = keyboard_check(ord("B"))
		left = keyboard_check(ord("F"))
		jump = keyboard_check_pressed(ord("L"))
	}
	if (global.fase == 7)
	{
		right = keyboard_check(ord("A"))
		left = keyboard_check(ord("D"))
		jump = keyboard_check_pressed(ord("W")) or keyboard_check_pressed(vk_space)
	}
	if (global.fase == 8)
	{
		right = keyboard_check(ord("A"))
		left = keyboard_check(ord("D"))
		jump = keyboard_check_pressed(ord("W")) or keyboard_check_pressed(vk_space)
	}
	if (global.fase == 9)
	{
		right = keyboard_check(ord("A"))
		left = keyboard_check(ord("D"))
		jump = keyboard_check_pressed(ord("W")) or keyboard_check_pressed(vk_space)
	}
	if (global.fase == 10)
	{
		right = keyboard_check(ord("A"))
		left = keyboard_check(ord("D"))
		jump = keyboard_check_pressed(ord("W")) or keyboard_check_pressed(vk_space)
	}
}

//Função responsável pela movimentação do player
movimento = function()
{

	velH = (right - left) * mVelH
	//x += velH
	
	//Gravidade do bot
	if(!chao)
	{
		velV += grav
	
		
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
	chao = place_meeting(x,y+1, obj_parede)
}

Olhar = function()
{
	if (left)
	{
		image_xscale = -1
	}
	if (right)
	{
		image_xscale = 1
	}
}
Particulas = function()
{
	if (right)
	{
		instance_create_layer(x - 10,y,"Jogadores", obj_particulaBOT)
	}
	else if (left)
	{
		instance_create_layer(x + 10,y, "Jogadores", obj_particulaBOT)
	}
}