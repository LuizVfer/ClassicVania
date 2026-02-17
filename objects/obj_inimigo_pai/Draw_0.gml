draw_sprite_ext(sprite_index, image_index, x, y, xscale, image_yscale, image_angle, image_blend, image_alpha)
//so desenho o shader se eu nao estiver totalvmente visivel
if(image_alpha < 0.7)
{
    shader_set(sh_cor)
    draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, c_white, image_alpha)
    shader_reset()
}
