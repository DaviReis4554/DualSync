if (global.fase == 3)
{
	image_index = 1
	obj_portaBOT.x = 288
	obj_portaBOT.y = 192
	//instance_create_layer(96,192,"Cenario",obj_espinho)
	instance_create_layer(112,192,"Cenario",obj_espinho)
	instance_create_layer(32,161,"Cenario",obj_espinho)
}

if (global.fase == 5)
{
	image_index = 1
	instance_destroy(obj_porta)
}

if (global.fase == 8)
{
	sprite_index = spr_noTexture
}
else
{
	sprite_index = spr_btnRED
}