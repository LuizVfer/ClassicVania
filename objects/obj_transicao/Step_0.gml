var _player = instance_place(x, y, obj_player)

//toquei no player, eu faço a minha transicao
if(_player && ja_fiz = 0)
{
    //resetando tudo
    global.room_atual = noone
    fazer = true
    global.transicao = true
    
    with (_player) 
    {
        global.preserva = other.preservar
        //avisando os valores globais
        global.vida_atual = vida_atual
        global.heart_atual = heart_atual
        reseta_pos = true
        troca_estado(estado_wait)	
    }
}

//se eu devo fazer, eu faço
if(fazer)
{
    alpha += 0.01
    
    
    var _acao = function()
    {
        room_goto(destino)
        global.transicao = false
    }
    
    var _timersource = time_source_create(time_source_game, 20, time_source_units_frames, _acao)
    
    if(alpha > 1 && !ja_fiz)
    {
        time_source_start(_timersource)
        
        ja_fiz = true
    }
}