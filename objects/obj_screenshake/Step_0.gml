if(shake > 0)
{
    //faco a tela tremer
    var _shake_x = random_range(-shake, shake)
    var _shake_y = random_range(-shake, shake)
    view_set_xport(0, shake)
    view_set_yport(0, shake)
    
    //mudar a angulaçao da camera
    camera_set_view_angle(view_camera[0], _shake_x * .5)
    
}
else 
{
	//reseto a posicao de tudo
    view_set_xport(0, 0)
    view_set_yport(0, 0)
    
    camera_set_view_angle(view_camera[0], 0)
}

//fazendo o shake voltar para 0
shake = lerp(shake, 0, .1)