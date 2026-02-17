// Inherit the parent event
event_inherited();

//atualizar o meu recebe dano

recebe_dano = function(_dano = 1)
{
    instance_destroy()
}

cria_drop = function()
{
    
    var _item = instance_create_depth(x, y, depth, obj_drop,{
        item : item }) 
}


dropa_item = function()
{
    //faça a tocha dropar o que foi definido na variavel item
    //se fir kuvre ele tem 50 % de chance de nao dropar nd
    //45% de chance de dropar um coraçao
    //5% de chance de dropar uma carne
    
    switch (item) 
    {
        case "livre":
            var _chance = random(100)
            if(_chance > 90) item = "meat"
            else if (_chance > 80) item = "heart"
            else exit
        break
    }
    
    cria_drop()
    
}