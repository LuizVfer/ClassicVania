
enum SUBWEAPON
{
    AXE,
    BOOMERANG,
    HOLYWATER,
    KNIFE
}


global.subweapon = SUBWEAPON.KNIFE


//criando a font dos numeros
global.font_numb = font_add_sprite_ext(spr_font_numeros, "0123456789", 1, 5)

global.transicao = false
global.x_start = 0
global.y_start = 0
global.room_atual = noone
global.preserva = false
global.vida_atual = 10
global.heart_atual = 10



function aplica_screenshake(_valor = 1)
{
    if(instance_exists(obj_screenshake))
    {
        //so aplico o meu valor, se ele é maior que o shake do screenshake
        var _outro = obj_screenshake
        if(_outro.shake < _valor)
        {
            _outro.shake = _valor
        }
    }
}

//funcao p[ara aplicar o dano
function  aplica_dano(_dano = 1, _player = true)
{
    //pegando todo mundo em uma lista
    var _lista = ds_list_create()
    var _col = instance_place_list(x, y, obj_entidade, _lista, 1)
    
    //checando se a minha lista nao está vazia
    if(ds_list_size(_lista) > 0)
    {
        //interando pela minha lista
        var _qtd = ds_list_size (_lista)
        for (var i = 0; i < _qtd; i++)
        {
            var _outro = _lista[| i]
            
            
            
            //checando se foi o player que criou o dano
            if(_player) //dou dano em todo mundo
            {
                if(_outro.object_index == obj_player) continue
            }  
            else //so dou dano no player
            {
                //se o outro estiver invencivel eu saio daqui
                if(_outro.inv) exit
                if(_outro.object_index != obj_player) continue
            }
            
            //cheque se o outro esta na minha lista livre
            //se nao estiver, ele aplica o dano
            // e adiciona ele na lista
            //agora outro recebe o dano
            var _contem = array_contains(lista_livre, _outro)
            if(!_contem)
            {
                //se a lista nao contem o outro, eu aplico dano nele e adiciono ele á lista
                _outro.recebe_dano(_dano)
                array_push(lista_livre, _outro)
            }
        }
    }
    //me livro da lista
    ds_list_destroy(_lista)
}




function finalizou_animacao()
{
    //checando se a img_ind é maior do que a minha image index
    if(img_ind > image_index)
    {
        //ele terminou a animaçao
        img_ind = 0
        return true
    }
    else 
    {
    	img_ind = image_index
        return false
    }
}