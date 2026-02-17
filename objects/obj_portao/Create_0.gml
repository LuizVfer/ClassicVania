estado_idle     = new estado()
estado_sobe     = new estado()
estado_desce    = new estado()


tempo = 240
timer = 0

estado_idle.inicia = function()
{
    
}

estado_idle.roda = function()
{
    
}

estado_idle.finaliza = function()
{
    
}

estado_sobe.inicia = function()
{
    timer = tempo
}

estado_sobe.roda = function()
{
    timer --
    
    //aplicando o screenshake
    aplica_screenshake(1)
    
    if(timer > 0)
    {
        y -= 0.2
    }
    else 
    { 
        if(primeiro)
        {
            troca_estado(estado_desce)
        }
        else 
        {
            troca_estado(estado_idle)	
        }
        
    }
}

estado_sobe.finaliza = function()
{
    
}


estado_desce.inicia = function()
{
    timer = tempo   
}

estado_desce.roda = function()
{
    timer --
    if(timer > 0)
    {
        y += 0.2
    }
    else 
    {
    	troca_estado(estado_idle)
    }
}

estado_desce.finaliza = function()
{
    
}


inicia_estado(estado_idle)