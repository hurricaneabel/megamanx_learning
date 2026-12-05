// obj_floor_debris - Create Event
// Pedaço de chão quebrado.

// Sprite padrão.
// Normalmente o spikeball vai trocar esse sprite depois de criar.
sprite_index = spr_floor_debris_small;

image_speed = 0;
image_index = 0;

sprite_index = noone;

// =====================================================
// MOVIMENTO
// =====================================================

hsp = random_range(-1.5, 1.5);
vsp = random_range(-3.0, -1.2);

grv = 0.22;
max_fall_spd = 5;


// =====================================================
// VISUAL
// =====================================================

image_angle = irandom(359);
rot_spd = random_range(-8, 8);

image_xscale = choose(1, -1);
image_yscale = 1;

image_alpha = 1;


// =====================================================
// VIDA
// =====================================================

life = irandom_range(28, 45);
life_max = life;