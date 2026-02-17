alarm[0] = 400
//altura do meu pulo
vspeed = -5
//gravidade
gravity = .2

lista_livre = []

if(instance_exists(obj_player))
{
    var _dist = x - obj_player.x + random_range(-35, 35)
    
    hspeed = _dist * gravity / vspeed / 2
}
