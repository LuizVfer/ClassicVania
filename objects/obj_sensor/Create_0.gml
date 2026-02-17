qtd = 0
espera = false
iniciado = false

minha_acao = function()
{
    
}

libera_arena = function()
{
    //checando se eu to colidindo com algum inimigo
    var _inimigo = place_meeting(x, y, obj_inimigo_pai)
    
    //se eu toquei em algum inimigo, eu sei que o combate foi iniciado
    if(!iniciado)
    {
        if(_inimigo)
        {
            iniciado = true
        }
    }
    
    if(!_inimigo && iniciado)
    {
        with(entidade_controle)
        {
            troca_estado(estado_sobe)
        }
        
        with (obj_camera)
        {
            troca_estado(estado_segue)	
        }
        
        instance_destroy()
    }
    
    
}

colocando_camera_path = function()
{
    
    var _fim_path = function()
    {
        //criando a acao do meu timesoucer
        var _acao = function()
        {
            //vou avisar que eu volto a seguir meu alvo
            troca_estado(estado_segue)
            
            with (obj_player) 
            {
                troca_estado(estado_idle)	
            }
        }
        
        var _timersoucer = time_source_create(time_source_game, 20, time_source_units_frames, _acao)
        time_source_start(_timersoucer)
    }
    
    with (obj_player) 
    {
        troca_estado(estado_wait)	
    }
    
    //colocando a camera no path definido
    with(obj_camera)
    {
        path = other.path
        path_spd = other.cam_vel
        
        troca_estado(estado_path)
        //avisando para a camera qual a acao final dela
        fim_path = method(id, _fim_path)
    }
    
    
    //me destruindo
    instance_destroy()
}

player_entrando_arena = function()
{
    //colocando o jogador no estado de espera
    with (obj_player) 
    {
        troca_estado(estado_wait)	
    }
    
    //criando açao da camera e do player com o delay do time source
    //colocar a caemra no path
    //definir a velocidade da camera
    //camera
    var _acao = function()
    {
        with(obj_camera)
        {
            path = other.path
            path_spd = other.cam_vel
            troca_estado(estado_path);
        }
        
        //colocando o player no estado de entrando indo para a direita
        with(obj_player)
        {
            troca_estado(estado_entrando_portao)
            velh = other.player_velh
        }
    }
    
    var _acao2 = function()
    {
        with(obj_player)
        {
            troca_estado(estado_idle)
        }
    }
    
    //criando meu timesource
    var _timersoucer = time_source_create(time_source_game, 240, time_source_units_frames, _acao)
    var _timersoucer2 = time_source_create(time_source_game, 480, time_source_units_frames, _acao2)
    
    time_source_start(_timersoucer)
    time_source_start(_timersoucer2)
    
    with(entidade_controle) 
    {
        troca_estado(estado_sobe)
    }
    //me destruindo
    instance_destroy()
}


criando_inimigos = function()
{
    //criando o time source para instanciar os inimigos na posicao desejada
    var _acao2 = function()
    {
        //criando o inimigo na posicao do objeto posicao inimigos
        var _x = posicao_inimigos.x
        var _y = posicao_inimigos.y
        
        //se eu estou criando os inimigos na horizontal eu adiciono o qtd no eixo x
        //caso o contraio vai ser no eixo y
        if(orientacao_inimigos == "horizontal")
        {
            _x += qtd * dist_inimigos
        }
        else 
        {
            _y -= qtd *	dist_inimigos
        }
        
        var _inimigo = instance_create_layer(_x , _y, "Inimigos", inimigo_criado)
        _inimigo.timer_espera = espera_inimigo
        _inimigo.dir = direcao_inimigo
        qtd ++
    } 
    
    var _timesoucer2 = time_source_create(time_source_game, espera_criacao, time_source_units_frames, _acao2, [], qtd_inimigos)
    
    var _acao3 = function()
    {
        espera = false
    }
    
     var _timesouce_espera = time_source_create(time_source_game, 10, time_source_units_seconds, _acao3)
    
    //so rodo isso se eu nao tenho que esperar
    if(!espera)
    {
        time_source_start(_timesoucer2)
        time_source_start(_timesouce_espera)
        espera = true
        qtd = 0
    }
    
    if(!repetir) instance_destroy()
}


//definindo a minha acao com base na acao
switch (def_acao) 
{
    case "libera_arena": minha_acao = libera_arena break	
    case "colocando_camera_path": minha_acao = colocando_camera_path break	
    case "player_entrando_arena": minha_acao = player_entrando_arena break	
    case "criando_inimigos": minha_acao = criando_inimigos break	
}
