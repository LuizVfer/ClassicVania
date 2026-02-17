tile_col = layer_tilemap_get_id("tl_level")
col = [tile_col, obj_colisor]
chao = false

switch (item) 
{
    case "heart": sprite_index = spr_item_heart break	
    case "meat": sprite_index = spr_item_meat break	
    case "axe": sprite_index = spr_item_axe break	
    case "boomerang": sprite_index = spr_item_boomerang break	
    case "holywater": sprite_index = spr_item_holywater break	
    case "knife": sprite_index = spr_item_knife break	
}

//criando um metodo para cada situaçao
heart = function()
{
    //codigo para adiconar um valor de coraçoes
    obj_player.ganha_coracao()
}

meat = function()
{
    //codigo para recuperar vida
    obj_player.ganha_vida()
}

axe = function()
{
    global.subweapon = SUBWEAPON.AXE
}

boomerang = function()
{
    global.subweapon = SUBWEAPON.BOOMERANG
}

holywater = function()
{
    global.subweapon = SUBWEAPON.HOLYWATER
}

knife = function()
{
    global.subweapon = SUBWEAPON.KNIFE
}