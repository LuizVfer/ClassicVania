if(finalizou_animacao())
{
    instance_destroy()
    //criando o osso de fato
    instance_create_depth(x, y, depth - 1, obj_bone) 
}