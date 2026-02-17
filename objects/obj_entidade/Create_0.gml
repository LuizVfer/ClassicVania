vida_max = 1
vida_atual = 1
inv = false
inv_timer = 60

lista_livre = []

xscale = image_xscale
velh = 0
velv = 0
max_velh = 1
max_velv = 1
grav = .2
chao = noone

lay_col = layer_tilemap_get_id("tl_level")
colisor = [obj_colisor, lay_col]


//checando se eu estou no chao
checa_chao = function()
{
    chao = place_meeting(x, y + 1, colisor)
}

movimento_vertical = function()
{
    if(!chao)
    {
        if(velv < max_velv) velv += grav
        else velv = max_velv
    }    
    else 
    {
    	velv = 0
    }
}
//ajustando a direçao em que o player olha
ajusta_xscale = function()
{
    if(velh != 0)
    {
        xscale = (sign(velh))
    }
}

//metodo para pisca
blick = function()
{
    if(inv)
    {
        //diminuindo o valor do inv timer
        inv_timer--
        
        image_alpha = abs(sin(inv_timer/ 5))
        
        if(inv_timer <= 0)
        {
            inv = false
            image_alpha = 1
        } 
    }
}

//meu metodo para receber dano
function recebe_dano(_dano = 1)
{
    if (inv) exit
    vida_atual -= _dano
    //garantindo que a vida atual nao fique negativa
    vida_atual = clamp(vida_atual, 0, vida_max)
    
    //vou para o estado de dano
    troca_estado(estado_hurt)
    
    //se eu to sem vida eu morro
    if(vida_atual <= 0)
    {
        instance_destroy()
    }
    
}