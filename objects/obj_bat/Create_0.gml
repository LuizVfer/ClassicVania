// Inherit the parent event
event_inherited();

vida_max = 1
vida_atual = vida_max

velh = -1

var _acao = function()
{
    instance_destroy()
}

var _time_source = time_source_create(time_source_game, 600, time_source_units_frames, _acao)
time_source_start(_time_source)
