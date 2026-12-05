// obj_enemy2_head - Create Event


// =====================================================
// DONO
// =====================================================

owner = noone;


// =====================================================
// STATUS
// =====================================================

hp = 1.7;

can_be_hit = true;

last_damage = 0;


// =====================================================
// DANO DE CONTATO
// =====================================================

can_damage_player = true;

contact_damage = 0;


// =====================================================
// VISUAL DEBUG
// =====================================================

sprite_index = spr_enemy2_head_debug;

image_speed = 0;

visible = false;

mask_index = spr_enemy2_head_debug;


// =====================================================
// PIERCE
// =====================================================
//
// Permite o overkill pierce.
// Se o dano do tiro for maior que o HP restante,
// o projétil continua atravessando.

can_be_pierced_on_death = true;