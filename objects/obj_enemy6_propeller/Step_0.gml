// obj_enemy6_propeller - Step Event


// =====================================================
// HÉLICE CONECTADA AO CORPO
// =====================================================

if (!detached)
{
    if (instance_exists(owner))
    {
        // Segue o corpo.
        x = owner.x + follow_offset_x * owner.image_xscale;

        y = owner.y + follow_offset_y;

        // Copia a direção e a escala.
        image_xscale = owner.image_xscale;
        image_yscale = owner.image_yscale;

        // Mantém na frente do corpo.
        depth = owner.depth - 1;
    }
    else
    {
        // Se o corpo deixar de existir,
        // destrói a hélice por enquanto.
        instance_destroy();
        exit;
    }
}

// =====================================================
// SOM DA HÉLICE
// =====================================================

if (image_speed > 0 && instance_exists(owner))
{
    if (!flap_playing)
    {
        flap_sound_id = audio_play_sound(flap_sound, 1, true);
		audio_sound_pitch(flap_sound_id, 1.5);

        flap_playing = true;
    }
}
else
{
    if (flap_playing)
    {
        audio_stop_sound(flap_sound_id);

        flap_playing = false;
    }
}