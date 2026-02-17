//iniciando a maquina de estados

function estado() constructor 
{
    //metodo que vai rodar ao iniciar um estado
    static inicia   = function() {}
    //metodo onde a logica do estado vai roda
    static roda     = function() {}
    //metodo que finaliza o estado
    static finaliza = function() {}
}

//preciso de funçoes para me ajudar a trabalhar com a maquina de estados
//funcao para iniciar o estado inicial

function inicia_estado (_estado)
{
    //criar uma variavel apra saber o estado atual
    estado_atual = _estado
    estado_atual.inicia()
}

//funcao para trocar de estado
function  troca_estado(_estado)
{
    //finalizando o estado atual
    estado_atual.finaliza()
    
    //mudando o estado atual
    estado_atual = _estado
    
    //inicializando o estado novo
    estado_atual.inicia()
}

//eu preciso rodar a logica do estado
function roda_estado()
{
    estado_atual.roda()
}