// obj_enemy3_missile - Create Event

dir = 1;
spd = 4;

// Dano separado do míssil.
damage = 2;

life = 140;

hit_sprite = spr_enemy3_shot1_effect;

// Sprite de explosão quando acerta o X.
hit_player_sprite = spr_explosion_damage1;


image_speed = 0.25;
image_xscale = dir;

mask_index = -1;


// =====================================================
// FUMAÇA DO MÍSSIL
// =====================================================

smoke_timer = 0;
smoke_timer_max = 4;

// =====================================================
// SOM DO MÍSSIL
// =====================================================
//
// Toca quando o míssil nasce.
audio_play_sound(snd_enemy3_missile, 1, false);
