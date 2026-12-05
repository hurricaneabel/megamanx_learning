// obj_X_projectile_hit - Step Event
// Toca som opcional e some quando a animação termina.


// =====================================================
// TOCAR SOM UMA VEZ
// =====================================================
//
// Não tocamos no Create porque normalmente quem cria o efeito
// define hit_sound logo depois.

if (!sound_played)
{
    sound_played = true;

    if (hit_sound != noone)
    {
        audio_play_sound(hit_sound, 1, false);
    }
}


// =====================================================
// DESTRUIR NO FINAL DA ANIMAÇÃO
// =====================================================

if (image_index >= image_number - 1)
{
    instance_destroy();
}