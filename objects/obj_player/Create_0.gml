event_inherited()

//fui criado
//vou checar se a minha posicao inicial foi alterada
if(global.x_start != 0 && global.y_start != 0)
{
    x = global.x_start
    y = global.y_start
}

vida_max = 10
vida_atual = vida_max
heart_max = 20
heart_atual = heart_max
custo_heart = 3

reseta_pos = true
#region criaçao do estados

//criando o primeiro estado do meu player
estado_idle   = new estado()
estado_crouch = new estado()
estado_walk   = new estado() 
estado_jump   = new estado()
estado_stair  = new estado()
estado_hurt   = new estado()
estado_wait   = new estado()
estado_entrando_portao   = new estado()
estado_dead  = new estado()

#endregion

#region variaveis

img_ind = 0
xscale = image_xscale
hurt_xscale = 1
timer_morte = 60

espera = false

//pegando a colisao com o level
lay_col = layer_tilemap_get_id("tl_level")
lay_stair = layer_tilemap_get_id("tl_escada")
colisor = [obj_colisor, lay_col]

#endregion

//controles
up          = noone
down        = noone
left        = noone
right       = noone
jump        = noone
attack      = noone
subweapon   = noone

//variaveis de controle para saber se eu estou realizando um ataque
atacando = false
meu_chicote = noone
chicote_x = 0
chicote_y =0

//movimentaçao
velh = 0
velv = 0
max_velh = 1
max_velv = 5
grav = .2
escada_ang = 0
chao = false
escada_up = 0

//variaveis de desenho
var _view_w = camera_get_view_width(view_camera[0])
var _view_h = camera_get_view_height(view_camera[0])
var _disp_w = display_get_gui_width()
var _disp_h = display_get_gui_height()

//a escala é a divisao de um pelo outro
escala = round(_disp_w / _view_w)

//pegando o tamanho da sprite da vida vazia
spr_vida_e_w = sprite_get_width(spr_vida_empty)




#region metodos

//metodo de pegar os controles
controles = function ()
{
    up          = keyboard_check(vk_up)
    down        = keyboard_check(vk_down)
    left        = keyboard_check(vk_left)
    right       = keyboard_check(vk_right)
    jump        = keyboard_check_pressed(ord("X"))
    attack      = keyboard_check_pressed(ord("C"))
    subweapon   = keyboard_check_pressed(ord("Z"))
}

reinicia_level = function()
{
    global.subweapon = SUBWEAPON.KNIFE
    
    if(global.room_atual == noone) room_restart()
    else room_goto(global.room_atual)
    	
    
}

instancia_cam = function()
{
    if(!instance_exists(obj_camera)) instance_create_layer(x, y, layer, obj_camera)
        
    if(!instance_exists(obj_screenshake)) instance_create_layer(x, y, layer, obj_screenshake)
}

function recebe_dano(_dano = 1)
{
    if (inv) exit
    vida_atual -= _dano
    //garantindo que a vida atual nao fique negativa
    vida_atual = clamp(vida_atual, 0, vida_max)
    
    //vou para o estado de dano
    troca_estado(estado_hurt)
    
    
    
}

//movimento horizontal
movimento_horizontal = function()
{
    velh = (right - left) * max_velh
}

entrando_escadas = function()
{
    //colisao com a escada
    var _escada = collision_rectangle(x - (xscale * 4), y - 4, x + (xscale * 10), y + 4, lay_stair, 0, 1)
    
    //checando se eu estou tocando nas escadas
    if(_escada)
    {
        
    }
    else 
    {
    	return false
    }
    
    var _ang = 0
    for (var i = 45; i < 360; i += 90) 
    {
        //tamanho minimo da escada
        var _x = x + lengthdir_x(32, i)
        var _y = y + lengthdir_y(32, i)
        var _col = collision_circle(_x, _y, 2, lay_stair, 0 ,1)	
        
        if(_col)
        {
            _ang = i
        }
    }
    
    if(_ang == 0)
    {
        return false
    }
    
    escada_ang = _ang
    //eu vou checar se ele quer subir ou descer
    if(up && _ang < 140)
    {
        //estou subindo
        //aviso que ele pode trocar o estado se ele quiser
        escada_up = true
        return true
    }
    if(down && _ang > 140)
    {
        //estou descendo
        //aviso que ele pode trocar o estado se ele quiser
        //eu vou aumentar o angulo das escadas em 180
        escada_ang += 180;
        escada_up = false
        return true
    }
}



atualiza_pos_chicote = function()
{
    //se estou atacando e eu tenho um chicote. eu atualizo a posicao do chicote
    if(instance_exists(meu_chicote))
    {
        chicote_x = x - (9 * xscale)
        chicote_y = y - sprite_yoffset + sprite_get_bbox_top(sprite_index) + 8
        meu_chicote.x = chicote_x
        meu_chicote.y = chicote_y
    }
}

ganha_coracao = function(_qtd = 1)
{
    heart_atual = min(heart_atual + _qtd, heart_max)
}

ganha_vida = function (_qtd = 1)
{
    vida_atual = min(vida_atual + _qtd, vida_max)
}

//definindo o meu custo de coraçoes
define_custo_heart = function()
{
    switch (global.subweapon) 
    {
    	case SUBWEAPON.AXE: custo_heart = 2 break
    	case SUBWEAPON.BOOMERANG: custo_heart = 2 break
    	case SUBWEAPON.HOLYWATER: custo_heart = 3 break
    	case SUBWEAPON.KNIFE: custo_heart = 1 break

    }
}

desenha_subweapon = function()
{
    var _esc = escala
    var _marg = 20 + 8 * _esc
    var _x = _marg
    var _y = 20 + 8 * _esc
    var _sprite = spr_item_knife
    
    switch (global.subweapon) 
    {
    	case SUBWEAPON.AXE: _sprite = spr_item_axe break
    	case SUBWEAPON.BOOMERANG: _sprite = spr_item_boomerang break
    	case SUBWEAPON.HOLYWATER: _sprite = spr_item_holywater break
    	case SUBWEAPON.KNIFE: _sprite = spr_item_knife break
    }
    
    
    draw_sprite_ext(spr_slot_subweapon, 0, _x, _y, _esc, _esc, 0, c_white, 1)
    
    //desenhando a subweapon
    draw_sprite_ext(_sprite, 0, _x, _y, _esc * 0.8, _esc * 0.8, 0, c_white, 1)
    draw_set_font(global.font_numb)
    draw_set_halign(0)
    draw_set_valign(1)
    var _string_h = string_height("1") * _esc
    draw_text_transformed(_x + 30, _y + _string_h, heart_atual, _esc, _esc, 0)
    draw_set_font(-1)
    draw_set_halign(0)
    draw_set_valign(0)
    
}

//metodo para desenhar a minha vida
desenha_vida = function()
{
    var _esc = escala * 1.5
    var _marg = 35 + 8 * _esc
    //desenhando a sprite de vida
    for (var i = 0; i < vida_max; i++) 
    {
    	var _x = _marg + (i * spr_vida_e_w * _esc)
        //so desenho ele, se vida atual for menor do que i
        var _sprite = vida_atual > i ? spr_vida_full : spr_vida_empty
        var _cor = c_white
        if(vida_atual > i) _cor = c_red
        
        draw_sprite_ext(_sprite, 0, _x, 20, _esc, _esc, 0, _cor, 1)
        
    }
    
    //desenhando a vida atual
    //for (var i = 0; i < vida_atual; i++) 
    //{
    	//var _x = 20 + (i * spr_vida_e_w * escala)
        //draw_sprite_ext(spr_vida_full, 0, _x, 20, escala, escala, 0, c_red, 1)
    //}
}

//metodo de ataque
cria_ataque = function()
{
    var _arma = obj_chicote
    //eu so posso comecar a atacar se eu nao estou atacando atualmente
    if(!atacando)
    {
        //checar se a pessoa apertou o botao de ataque
        if(attack or subweapon)
        {
            if(subweapon)
            {
                //define o meu custo
                define_custo_heart()
                _arma = obj_ini_subweapon
                //checando se eu tenho coraçoes suficiente para fazer isso
                if(heart_atual - custo_heart < 0) exit
                heart_atual -= custo_heart
            } 
            //estou atacando
            atacando = true
            image_index = 0
            
            //eu crio o meu chicote
            chicote_x = x - (9 * xscale)
            chicote_y = y - sprite_yoffset + sprite_get_bbox_top(sprite_index) + 8
            meu_chicote = instance_create_depth(chicote_x, chicote_y, 100 + 1, _arma)
            meu_chicote.image_xscale = xscale
            meu_chicote.depth = depth -1
        }
    }
    else //se eu estou atacando
    {
    	//eu ja estou atacando
        //defina qual a sprite que eu devo usar
        switch(estado_atual)
        {
            //estado idle
            case estado_idle: sprite_index = spr_player_attack; break;
            
            //estado crunch
            case estado_crouch: sprite_index = spr_player_crouth_attack; break;
            
            //estado walk 
            case estado_walk: sprite_index = spr_player_attack;  break;
            
            //estado de jump
            case estado_jump: sprite_index = velv < 0 ? spr_player_stairs_attack_up : spr_player_stairs_attack_down break;
            
            //estado de escada
            case estado_stair: sprite_index = escada_up ? spr_player_stairs_attack_up : spr_player_stairs_attack_down break;
        }
        
        //checando se a animaçao acabou
        if(finalizou_animacao())
        {
            //paro de atacar
            atacando = false
            
            //defindo a sprite dele
            switch (estado_atual) 
            {
            //estado idle
            case estado_idle: sprite_index = spr_player_idle; break;
            //estado crunch
            case estado_crouch: sprite_index = spr_player_crouth break;
            //estado walk   
            case estado_walk: sprite_index = spr_player_walk break;
            //case jump
            case estado_jump: sprite_index = spr_player_jump break;
            //case escada
            case estado_stair: sprite_index = escada_up ? spr_player_climp_up :spr_player_climp_down break;
                
            }
        }
        
    }
}

#endregion



#region estados
#region estado idle
//criando o inicia do estado idle
estado_idle.inicia   = function()
{
    if(!atacando) sprite_index = spr_player_idle
}

estado_idle.roda     = function()
{
    //TODO logica do estado idle
    // indo para o estado de crouch
    if(down) troca_estado(estado_crouch)
        
    cria_ataque()
    
    //indo para o estado de walk
    if(right xor left && !atacando)
    {
        troca_estado(estado_walk)
    }
    
    //podendo pular
    if(jump)
    {
        troca_estado(estado_jump)
        velv = -max_velv
    }
    
    //subindo nas escadas
    if(!atacando)
    {
        if (entrando_escadas()) troca_estado(estado_stair)
    }
    
    if(!chao) troca_estado(estado_jump)
    
}

estado_idle.finaliza = function()
{
    
}
#endregion

#region estado crouch

estado_crouch.inicia = function()
{
    if(!atacando) sprite_index = spr_player_crouth
}

estado_crouch.roda   = function()
{
    //TODO logica do estado crouch
    velh = 0
    // indo para o estado de idle
    if(!down) troca_estado(estado_idle)
        
    cria_ataque()
    
    if(!chao) troca_estado(estado_jump)
        
    
}

estado_crouch.finaliza = function ()
{
    
}

#endregion

#region estado walk

estado_walk.inicia = function()
{
    if(!atacando) sprite_index = spr_player_walk
}

estado_walk.roda = function()
{
    //TODO logica do estado walk
    movimento_horizontal()
    
    cria_ataque()
    
    if (atacando) 
    {
    	velh = 0
    }
    
    
        //indo para o estado idle
        if(velh == 0) troca_estado(estado_idle)
        
    //indo para o estado crouch
    if(down) troca_estado(estado_crouch)
     
    //indo para o estado de jump   
    if(jump)
    {
        troca_estado(estado_jump)
        velv = -max_velv
    }
    
    if(!chao) 
    {
        troca_estado(estado_jump)
        velh = 0
    }
    
    //subindo nas escadas
    if(!atacando)
    {
        if (entrando_escadas()) troca_estado(estado_stair)
    }
}

estado_walk.finaliza = function()
{
    
}

#endregion

#region estado jump

estado_jump.inicia = function()
{
    sprite_index = spr_player_jump
}
estado_jump.roda = function()
{
    //ajustando a minha imagem index
    //so posso fazer isso se eu nao estou atacando
    if(!atacando) image_index = velv < 0 ? 0 : 1
        
    cria_ataque()
    
    movimento_vertical()
    //saindo do pulo
    if(chao)
    {
        troca_estado(estado_idle)
    }
    
    //subindo nas escadas
    if (entrando_escadas()) troca_estado(estado_stair)

    
}
estado_jump.finaliza = function()
{
    velh = 0
    
    image_speed = 1
}
#endregion

#region estado escada

estado_stair.inicia = function()
{
    //parei de colidir com o tudo
    colisor = [];
    
    //falando que eu fico atras da escada
    depth = 901
    
    
    //testando para ver qual a posicao x da escada
    //pegando a posicao x da grid
    var _x = (x div 8)
    var _y = ((y + down-up) div 8)
    x = _x * 8
    
    var _ang = escada_up? escada_ang: escada_ang - 180
    
    var _marg = 8
    
    switch (_ang) 
    {
    	case 45 : _marg = -4 break
        case 135: _marg = 4 break
        case 225: _marg = -2 break
        case 315: _marg = 2 break
    }
    
    //checando a colisao com os tiles da escada
    for (var i = -2; i <= 2; i++) 
    {
        var _xx = (_x + i)
        
        //checando se tem um tile na posicao que eu dei
        var _col = tilemap_get_at_pixel(lay_stair, _xx * 8, _y * 8)	
        
        //se o col for 0, ele nao achou nada
        //caso contrario o col achou alguma coisa
        
        if(_col)
        {
            x = _xx * 8 + _marg
        }
    }
    
    if(!atacando) sprite_index = up ? spr_player_climp_up: spr_player_climp_down
}

estado_stair.roda = function()
{
    cria_ataque()
    velh = 0
    velv = 0
    
    if(atacando) 
    {
        image_speed = 1
        exit
    }
    
    
    var _velh = lengthdir_x(1, escada_ang)
    var _velv = lengthdir_y(1, escada_ang)
    
    image_speed = 0
    if(up)
    {
        escada_up = true
        sprite_index = spr_player_climp_up
        velh = _velh
        velv = _velv
        image_speed = 1
        
        //eu vou olhar se acabou a escada para cima
        var _chao = [obj_colisor, lay_col]
        var _nochao = place_meeting(x, y + 1, _chao)
        var _livre = !place_meeting(x, y, lay_col)
        
        //checando se a escada acabou
        var _x = x + lengthdir_x(32, escada_ang)
        var _y = y + lengthdir_y(32, escada_ang)
        
        var _fim_esc = !collision_point(_x, _y, lay_stair, 1, 1)
        
        if(_fim_esc && _nochao && _livre)
        {
            troca_estado(estado_idle)
        }
    }
    if(down)
    {
        escada_up = false
        sprite_index = spr_player_climp_down
        velh = -_velh
        velv = -_velv
        image_speed = 1
        
        //eu vou olhar se acabou a escada para baixo
        var _chao = [obj_colisor, lay_col]
        var _nochao = place_meeting(x, y + 1, _chao)
        var _livre = !place_meeting(x, y, lay_col)
        
        //checando se a escada acabou
        var _x = x + lengthdir_x(16, escada_ang + 180)
        var _y = y + lengthdir_y(16, escada_ang + 180)
        
        var _fim_esc = !collision_point(_x, _y, lay_stair, 1, 1)
        
        if(_fim_esc && _nochao && _livre)
        {
            troca_estado(estado_idle)
        }
    }
    
    //indo para o estado de jump   
    if(jump)
    {
        troca_estado(estado_jump)
        velv = -max_velv
    }

}

estado_stair.finaliza = function()
{
    colisor = [obj_colisor, lay_col]
    velh = 0
    velv = 0
    depth = 500
}
#endregion

#region estado hurt

estado_hurt.inicia = function()
{
    sprite_index = spr_player_hurt
    velh = xscale * -2
    velv = -3
    y -= 1
    
    inv = true
    inv_timer = 120
    
    //salvando o xscale desse estado
    hurt_xscale = xscale
}

estado_hurt.roda = function()
{
    checa_chao()
    movimento_vertical() 
    if(chao) velh = 0
    xscale = hurt_xscale 
    
    if(vida_atual <= 0)
    {
        if(chao)
        {
            troca_estado(estado_dead)
            exit
        }
    }
    
        
    //se acabou o tempo de inv eu deixo de ser invencivel e volto para o estado de idle
    if(inv_timer <= 60)
    {
        troca_estado(estado_idle)
    }
}

estado_hurt.finaliza = function()
{
    image_alpha = 1
}

estado_wait.inicia = function()
{
    sprite_index = spr_player_idle
    velh = 0
    velv = 0
    inv = true
    espera = true
}

estado_wait.roda = function()
{
    checa_chao()
    movimento_vertical()
}

estado_wait.finaliza = function()
{
    inv = false
    espera = false
}

#endregion

#region estado entrando portao
estado_entrando_portao.inicia = function()
{
    sprite_index = spr_player_walk
    
    //fazendo eu para o estado de wait em 1 segundo
    var _acao = function()
    {
        troca_estado(estado_wait)
    }
    
    var _timersource = time_source_create(time_source_game, 60, time_source_units_frames, _acao)
    time_source_start(_timersource);
    
}

estado_entrando_portao.roda = function()
{
    velh = 1
}

estado_entrando_portao.finaliza = function()
{
    
    
}

#endregion

#region estado morto

#endregion

estado_dead.inicia = function()
{
    sprite_index = spr_player_dead
    velv = max_velv
    velh = 0
    inv = true
    espera = true
    timer_morte = 60 
    reseta_pos = false
    global.preserva = false
}

estado_dead.roda = function()
{
    timer_morte--
    if(timer_morte <= 0)
    {
        reinicia_level()
    }
}


estado_dead.finaliza = function()
{
    
}
#endregion
#endregion

//se eu tenho q preservar as minhas informaçoes eu carrego elas agora
if(global.preserva)
{
    vida_atual = global.vida_atual
    heart_atual = global.heart_atual
}

//definindo o estado inicial dele

inicia_estado(estado_idle) 
instancia_cam()
