// obj_X_projectile_hit - Create Event
// Efeito visual quando tiro, explosão ou impacto acontece.

image_index = 0;
image_speed = 0.70;


// =====================================================
// SOM OPCIONAL
// =====================================================
//
// noone = não toca som.
// Quem cria este efeito pode escolher o som.

hit_sound = noone;

// Garante que o som toque só uma vez.
sound_played = false;