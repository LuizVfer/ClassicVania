if(fazer)
{
    var _ang = 45
    var _up  = true
    var _spr = spr_player_climp_up
    var _xscale = 1
    
    switch (direcao) 
    {
        case "135": _ang = 135; _xscale = -1 break
    	case "255": _ang = 45; _up = false; _spr = spr_player_climp_down  _xscale = -1 break
    	case "315": _ang = 135 ; _up = false; _spr = spr_player_climp_down break
    }
    //so se eu fui acionado, ai eu mudo a posicao do player
    with (obj_player) 
    {
        x = other.pos_x	
        y = other.pos_y
        
        obj_camera.x = x
        obj_camera.y = y
        
        //avisando ao player que o estado dele é o das escadas mano
        troca_estado(estado_stair)
        escada_ang = _ang
        escada_up = _up
        sprite_index = _spr
        xscale = _xscale 
    }
    instance_destroy()
}