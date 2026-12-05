// obj_enemy3_shock - Create Event

dir = 1;

// Um pouco mais lento no deslocamento horizontal,
// para parecer mais pesado e mais próximo do original.
spd = 4.5;

// Dano separado do shock.
damage = 1;

// Tempo que ele fica na tela
life = 120;

// Animação mais rápida.
image_speed = 2;

image_xscale = dir;
mask_index = -1;

// Evita acertar o player a cada frame.
player_hit_cooldown = 0;

// Mantém o choque apoiado no chão.
vsp = 0;
grv = 0.20;
max_fall_spd = 2.5;