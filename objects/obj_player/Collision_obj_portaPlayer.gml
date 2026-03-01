//Criar obj_passou, quando o personagem tocar na porta
instance_create_layer(obj_portaPlayer.x,obj_portaPlayer.y - 8,"Jogadores",obj_passou)
//Destruir o personagem
instance_destroy()
//Destruir a porta
instance_destroy(obj_portaPlayer)