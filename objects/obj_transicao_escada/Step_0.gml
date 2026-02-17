var _player = instance_place(x, y, obj_player)

//toquei no player, eu faço a minha transicao
if(_player)
{
    //eu vou travar o player

    with (_player) 
    {
        
        //se eu estou fazendo transicao entre escadas 
        //eu falo para o player nao resetar a posicao dele
        reseta_pos = false
        if(estado_atual == estado_stair)
        {
        	x = xprevious
            y = yprevious
            image_speed = 0
            other.fazer = true
            global.preserva = true
            //avisando os valores globais
            global.vida_atual = vida_atual
            global.heart_atual = heart_atual
        }
    }
    
    //nao estou mais controlando o player
    //checando se eu posso fazer a transicao
    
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