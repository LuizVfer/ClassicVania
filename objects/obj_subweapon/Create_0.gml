

alarm[0] = game_get_speed(gamespeed_fps) * 6

//varaveis para o boomerang
dist_max = 150
dist_vmax = 60
subi = false
voltei = false
terminei = false

subweapon = global.subweapon

posso_limpar = true

lista_livre = []

colidi_inimigo = function()
{
    var _inimigo = instance_place(x, y, obj_entidade)
    
    //criando o hit
    if(_inimigo)
    {
        //criando o hit
        //bati no inimigo indo para a esquerda ou direita? 
        var _x = hspeed > 0 ? _inimigo.bbox_left : _inimigo.bbox_right
        
        instance_create_depth(_x, y, depth, obj_hit)
        return true
    }
    return false
}

//definindo a sprite
switch (subweapon) 
{
    case SUBWEAPON.AXE: sprite_index = spr_axe break
    case SUBWEAPON.KNIFE: sprite_index= spr_knife break
    case SUBWEAPON.BOOMERANG: sprite_index= spr_boomerang break
    case SUBWEAPON.HOLYWATER: sprite_index= spr_holywater break
}


axe = function()
{
    //nao faço nada porque na hora que fui criado o comportamento está bom
    hspeed = 2 * image_xscale
    gravity = 0.1
    
    
    var _inimigo = instance_place(x, y, obj_inimigo_pai)
    if!(array_contains(lista_livre, _inimigo))
    {
        colidi_inimigo()
    }
    aplica_dano(3)
    
    
    //quando eu estiver caindo eu posso dar dano dnv
    if(vspeed > 0 && posso_limpar)
    {
        lista_livre = []
        //nao posso limpar
        posso_limpar = false
    }
}

knife = function()
{
    hspeed = 3 * image_xscale
    
    //se eu colidir com o inimigo eu morro
    //colidindo com um inimigo
    if(colidi_inimigo())
    {
        aplica_dano(2)
        instance_destroy()
    }
    
    
}

boomerang = function()
{
    //pegando a distancia viajada
    var _dist = abs(x - xstart)
    var _vdist = abs(y - ystart)
    
    //colidi com o player eu recupero os coraçao dele e me destruo
    var _player = instance_place(x, y, obj_player)
    if(_player)
    {
        //recuperando os coraçoes gastos do player
        _player.ganha_coracao(2)
        instance_destroy()
    }
    
    //Checando se eu colidi com algum drop
    var _drop = instance_place(x, y, obj_drop)
    if(_drop)
    {
        //arrasto o drop comigo
        _drop.x = x
        _drop.y = y
        _drop.vspeed = 0
    }
    
    
    var _inimigo = instance_place(x, y, obj_inimigo_pai)
    if!(array_contains(lista_livre, _inimigo))
    {
        colidi_inimigo()
    }
    
    aplica_dano(2)
    
    //so faço isso se nao estou subindo ou voltando
    if(!subi && !voltei) hspeed = 2 * image_xscale
    
    //se eu passei a distancia maxima, eu começo a ir para cima
    if(_dist > dist_max)
    {
        subi = true
    }
    
    if(subi && !voltei)
    {
        vspeed = -2
        hspeed = image_xscale * 1 
    }
    
    //se eu colidi o suficiente, eu começo a ir na direçao de onde eu vim
    if(_vdist > dist_vmax)
    {
        voltei = true
    }
    
    if(voltei && !terminei)
    {
        //achando a direçao que eu devo ir (de ondeu eu comecei)
        var _dir = point_direction(x, y, xstart, ystart)
        
        //pegando a diferença entre a direçao que eu quero ir e aque estou indo atualmente
        var _ang_dif = angle_difference(_dir, direction)
        
        //garantindo que a diferença vai ser de no maximo 5
        var _ang = clamp(_ang_dif, -5, 5)
        
        if(abs(_ang) <3) 
        { 
            terminei = true
            //tenho que limpar minha lista dos que ja receberam dano
            lista_livre = []
            
        }    

        
        speed = 2
        direction += _ang_dif
    }
}

holywater = function()
{
    var _lay = layer_tilemap_get_id("tl_level")
    var _col = [obj_colisor, _lay]
    var _chao = place_meeting(x, y + 1, _col)
    hspeed = 2 * image_xscale
    vspeed = 1
    
    if(colidi_inimigo())
    {
        _chao = true
    }
    
    aplica_dano(1)
    
    if(_chao)
    {
        instance_destroy()
        var _filho = instance_create_depth(x, y, depth, obj_holyfire)
        _filho. image_xscale = image_xscale
    }
    
    
}