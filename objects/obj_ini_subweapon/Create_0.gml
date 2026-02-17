img_ind = 0

//definindo a sprite com base na sprite global
switch (global.subweapon) 
{
    case SUBWEAPON.AXE: sprite_index = spr_axe_init break
    case SUBWEAPON.KNIFE: sprite_index= spr_knife_init break
    case SUBWEAPON.BOOMERANG: sprite_index= spr_boomerang_init break
    case SUBWEAPON.HOLYWATER: sprite_index= spr_holywater_init break
}




//criando os comportamentos
axe = function()
{
    instance_destroy()
    var _x = x + (image_xscale * 22)
    var _axe = instance_create_depth(_x, y, depth, obj_subweapon)
    _axe.image_xscale = image_xscale
    _axe.gravity = .1
    _axe.vspeed = -4
}

knife = function()
{
    instance_destroy()
    var _x = x + (image_xscale * 26)
    var _knife = instance_create_depth(_x, y, depth, obj_subweapon, {
        image_xscale : image_xscale})
}

boomerang = function()
{
    instance_destroy()
    var _x = x + (image_xscale * 26)
    var _boomerang = instance_create_depth(_x, y, depth, obj_subweapon, { 
        image_xscale : image_xscale})
}

holywater = function()
{
    instance_destroy()
    var _x = x + (image_xscale * 26)
    var _holywater = instance_create_depth(_x, y, depth, obj_subweapon, { 
        image_xscale : image_xscale})
    
}
