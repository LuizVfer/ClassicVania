// Inherit the parent event
event_inherited();

toquei_player = false

dir = -1
//meu metodo para receber dano
function recebe_dano(_dano = 1)
{
    vida_atual -= _dano
    //garantindo que a vida atual nao fique negativa
    vida_atual = clamp(vida_atual, 0, vida_max)
    
    //recebi o dano fico transparente
    image_alpha = 0
    
    //se eu to sem vida eu morro
    if(vida_atual <= 0)
    {
        instance_destroy()
    }
    
}

causa_dano_contato = function()
{
    //so aplico o dano e pronto
    var _player = instance_place(x, y, obj_player)
    if(_player && toquei_player = false)
    {
        aplica_dano(1, 0) 
        toquei_player = true
        alarm[0] = 60
    }
}

