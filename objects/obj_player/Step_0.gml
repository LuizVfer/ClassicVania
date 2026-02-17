checa_chao()
controles()
ajusta_xscale()
roda_estado()


if(keyboard_check_pressed(vk_backspace))
{
    room_restart()
}


//movimentaçáo horizontal
move_and_collide(velh, 0, colisor, 4)
//movimentaçao vertical
move_and_collide(0, velv, colisor, 12)
//se eu nao estou no estado de espera, eu posso tomar dano
if(!espera) blick()
atualiza_pos_chicote()





