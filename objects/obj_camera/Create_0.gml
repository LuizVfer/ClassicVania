//variaveis
alvo = noone
path = noone
path_spd = 3



//criando os meus estados
//preciso de um estado para seguir o player
estado_segue = new estado()
//preciso de um estado para a camera ficar idle
estado_idle = new estado()
//um estado que vaificar em um path
estado_path = new estado()
//um estado de transicao
estado_transicao = new estado()

estado_debug = new estado()


fim_path = function()
{
    
}


#region estado segue
estado_segue.inicia = function()
{
    
}

estado_segue.roda = function()
{
    //se eu estou sem alvo, eu fico idle
    if!(instance_exists(alvo))
    {
        troca_estado(estado_idle)
        exit
    }
    
    //seguindo o player
    //eu vou arredondar o valor de x e y
    x = round(lerp(x, alvo.x, .1))
    y = round(lerp(y, alvo.y, .1))
    
    if(keyboard_check_pressed(vk_tab))
    {
        troca_estado(estado_debug)
    }
    
}

estado_segue.finaliza = function()
{
    
}

#endregion

#region estado path

estado_path.inicia = function()
{
    
}

estado_path.roda = function()
{
    if(path == noone) 
    {
        troca_estado(estado_idle)
        exit
    }
    
    //seguindo o caminho do meu path
    if(path_position <= 0)
    {
        path_start(path, path_spd, path_action_stop, true) 
    }
    //acabou o path, eu volto a seguir o player
    if(path_position >= 1)
    {
        path = noone
    }
}

estado_path.finaliza = function()
{
    //removo o path
    fim_path()
}

#endregion

#region estado debug

estado_debug.inicia = function()
{
   
    
}

estado_debug.roda = function()
{
    x = mouse_x
    y = mouse_y
    
    if(keyboard_check_pressed(vk_tab))
    {
        troca_estado(estado_segue)
    }
}

estado_debug.finaliza = function()
{
    
}

#endregion








//checando se o player existe
if(instance_exists(obj_player)) alvo = obj_player

//path = pt_level01

//iniciando meu estado
inicia_estado(estado_segue)