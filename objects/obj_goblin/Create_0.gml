// Inherit the parent event
event_inherited();

//fica parado
estado_idle = new estado()
//ele se move
estado_move = new estado()
//pula
estado_jump = new estado()
//estado espera
estado_espera = new estado()

vida_max = 1
vida_atual = vida_max
toquei_player = false
max_velh = 1.5
max_velv =7
velh = 0
velv = 0
grav = .4


lay_col = layer_tilemap_get_id("tl_level")
colisor = [obj_colisor, lay_col]


tempo_troca = 120
timer_troca_estado = tempo_troca

timer_espera = 5

estado_espera.roda = function()
{
    movimento_vertical()
    checa_chao()
    
    timer_espera--
    if(timer_espera <= 0)
    {
        troca_estado(estado_move)
    }
}

#region estado idle

estado_idle.inicia = function()
{
    velh = 0
}

estado_idle.roda = function()
{
    timer_troca_estado--
    
    //trocando de estado
    if(timer_troca_estado <= 0)
    {
        var _novo_estado = choose(estado_move, estado_jump, estado_idle)
        troca_estado(_novo_estado)
    }
}

estado_idle.finaliza = function()
{
    timer_troca_estado = tempo_troca + random_range(-50, 50)
}

#endregion

#region estado move

estado_move.inicia = function()
{
    //escolhendo uma direçao
    velh = choose(-max_velh, max_velh)
}

estado_move.roda = function()
{
    movimento_vertical()
    checa_chao()
    timer_troca_estado--
    
    //checando se eu bati na parede
    if(place_meeting(x + xscale * sprite_width, y, colisor))
    {
        velh *= -1
    }
    
    
    //checando se eu estou proximo do player
    if(instance_exists(obj_player))
    {
        var _dist = point_distance(x, y, obj_player.x, obj_player.y)
        
        if(_dist < 100) 
        { 
            var _chance = random(100)
            
            if(_chance > 95)
            {
                troca_estado(estado_jump)
            }
            
        }
    }
    
    
    
    //trocando de estado
    if(timer_troca_estado <= 0)
    {
        var _novo_estado = choose(estado_move, estado_jump, estado_idle)
        troca_estado(_novo_estado)
    }
}

estado_move.finaliza = function()
{
    timer_troca_estado = tempo_troca + random_range(-50, 50)
}

#endregion

#region estado pula

estado_jump.inicia = function()
{
    chao = false
    velv = -max_velv
}

estado_jump.roda = function()
{
    movimento_vertical()
    checa_chao()
    
    //se eu toquei no chao eu troco de estado
    if(chao)
    {
        var _novo_estado = choose(estado_move, estado_idle)
        troca_estado(_novo_estado)  
    }
}

estado_jump.finaliza = function()
{
    timer_troca_estado = tempo_troca + random_range(-50, 50)
}

#endregion

inicia_estado(estado_espera)