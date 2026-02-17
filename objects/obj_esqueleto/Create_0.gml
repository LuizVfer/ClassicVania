// Inherit the parent event
event_inherited();

estado_idle = new estado()
estado_throw = new estado()
estado_espera= new estado()

max_velv = 5
grav = .2

img_ind = 0

tempo_troca = 120
timer_troca_estado = tempo_troca
timer_espera = 60

espera_osso = 10
timer_osso = espera_osso

dist_min = 150

olha_para_player = function()
{
    if(instance_exists(obj_player))
    {
        xscale = x > obj_player.x ? -1 : 1
    }
}

estado_espera.roda = function()
{
    timer_espera --
    
    if(timer_espera <= 0)
    {
        troca_estado(estado_idle)
    }
}

estado_idle.inicia = function()
{
    sprite_index = spr_inimigo_esqueleto_idle
}
estado_idle.roda = function()
{
    //chencando se o player esta dentro da distancia minima
    if(instance_exists(obj_player))
    {
        var _dist = point_distance(x, y, obj_player.x, obj_player.y)
        
        if(_dist < dist_min)
        {
            var _chance = random(1)
            //se a chance for maior q um certo valor ele joga o osso
            //e o tempo minimo ja passou
            if(_chance > 0.95)
            {
                timer_osso --
            }
            
            if(timer_osso <= 0)
            {
                timer_osso = espera_osso
                troca_estado(estado_throw)
            }
            
        }
    }
}
estado_idle.finaliza = function()
{
    
}

estado_throw.inicia = function()
{
    image_index = 0
    sprite_index = spr_inimigo_esqueleto_joga
    var _osso = instance_create_depth(x - (8 * xscale), y, depth - 1, obj_inimigo_osso_init)
    _osso.image_xscale = xscale
    
}
estado_throw.roda = function()
{
    //depois q eu terminei a minha animaçao, eu mudo de estado
    if(finalizou_animacao())
    {
        troca_estado(estado_idle)
    }
    
}
estado_throw.finaliza = function()
{
    
}

inicia_estado(estado_espera)