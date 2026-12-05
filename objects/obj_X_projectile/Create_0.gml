// obj_X_projectile - Create Event
// Objeto genérico para tiros do X.
// Ele pode virar shot1, shot2 ou shot3 dependendo das variáveis.

dir = 1;        // Direção: 1 direita, -1 esquerda
spd = 8;        // Velocidade
damage = 1;     // Dano
life = 45;      // Tempo até sumir

// Sprite de impacto.
// Por padrão, usa o impacto do tiro 1.
hit_sprite = spr_X_shot1_hit;

image_speed = 0.5;
image_xscale = dir;

// Usa a máscara de colisão do sprite atual.
// Assim spr_X_shot1 usa a máscara do spr_X_shot1,
// spr_X_shot2 usa a máscara do spr_X_shot2,
// spr_X_shot3 usa a máscara do spr_X_shot3.
mask_index = -1;

// Se true, o tiro atravessa inimigos fracos quando mata eles.
// Normalmente vamos usar true para tiro carregado.
pierce_weak_enemies = false;

// =====================================================
// NEON SHOT
// =====================================================
//
// true quando o tiro normal foi disparado durante o dash.
is_neon_shot = false;


// =====================================================
// SOM DO IMPACTO
// =====================================================
//
// Som padrão caso ninguém configure depois.

hit_sound = snd_smallhit;