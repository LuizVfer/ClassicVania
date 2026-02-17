//desenhando um retangulo escuro na minha tela
 if(fazer)
{
    var _x = camera_get_view_x (view_camera[0])
    var _y = camera_get_view_y (view_camera[0])
    var _larg = camera_get_view_width(view_camera[0])
    var _alt = camera_get_view_height(view_camera[0])
    
    
    depth = -1
    draw_set_alpha(alpha)
    draw_rectangle_colour(_x, _y, _x + _larg, _y + _alt, c_black, c_black, c_black, c_black, 0)
    draw_set_alpha(1)
} 