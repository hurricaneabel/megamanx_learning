// obj_enemy6_propeller - Create Event


// =====================================================
// 1. SPRITE
// =====================================================

sprite_index = spr_enemy6_propeller;
image_index = 0;

// O corpo definirá quando ela começa a girar.
image_speed = 0;


// =====================================================
// 2. CORPO QUE SERÁ SEGUIDO
// =====================================================

// Será preenchido pelo obj_enemy6.
owner = noone;


// =====================================================
// 3. POSIÇÃO RELATIVA
// =====================================================

// Se corpo e hélice possuem o mesmo canvas
// e a mesma origem, deixe ambos em zero.
follow_offset_x = 0;
follow_offset_y = 0;


// =====================================================
// 4. ESTADO DA HÉLICE
// =====================================================

// Mais tarde, na morte do inimigo,
// detached ficará true e a hélice se soltará.
detached = false;

// =====================================================
// SOM DA HÉLICE
// =====================================================

flap_sound = snd_flap;

flap_sound_id = noone;

flap_playing = false;

