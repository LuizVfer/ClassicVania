
if(image_index > 1.5)
{
    aplica_dano(dano)
    //criando o efeito de hit
    var _inimigo = instance_place(x, y, obj_inimigo_pai)
    if(_inimigo)
    {
        var _x = image_xscale > 0 ? _inimigo.bbox_left : _inimigo.bbox_right
        instance_create_depth(_x, _inimigo.y, depth, obj_hit)
    }
        
    
}


//me destruir quando a animaçao acabar
if(finalizou_animacao()) instance_destroy()