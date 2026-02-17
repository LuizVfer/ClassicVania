chao = place_meeting(x, y + 1, col)

if(!chao)
{
    vspeed += .1
}
else 
{
	vspeed = 0
}

var _player = instance_place(x, y, obj_player)

if(_player)
{
    switch (item) 
    {   
        case "heart": _player.ganha_coracao() break	
        case "meat": _player.ganha_vida() break	
        case "axe": axe() break	
        case "boomerang": boomerang() break	
        case "holywater": holywater() break	
        case "knife": knife() break		
    }
    
    //me destruindo
    instance_destroy()

}