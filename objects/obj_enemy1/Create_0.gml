// obj_enemy1 - Create Event
// Inimigo simples:
// - anda normalmente
// - tem 2 de vida
// - 2 tiros fracos fazem ele cair e explodir
// - tiro carregado / dano alto faz explodir direto


// =====================================================
// SPRITES
// =====================================================

spr_idle = spr_enemy1_idle;
spr_destroy = spr_enemy1_destroy;

sprite_index = spr_idle;
image_index = 0;
image_speed = 1;


// =====================================================
// STATUS / VIDA
// =====================================================

hp = 2;

// Dano de contato no player.
damage = 1;
contact_damage = 1;

// Pode tomar tiro?
can_be_hit = true;

// Pode causar dano no player ao encostar?
can_damage_player = true;

// Guarda o último dano recebido.
// O obj_X_projectile vai preencher isso.
last_damage = 0;

// Dano 2 ou maior faz explodir direto.
// Dano 1 faz cair e explodir depois.
high_damage_threshold = 2;

// Inimigo fraco.
// Tiro carregado pode atravessar se matar ele.
can_be_pierced_on_death = true;


// =====================================================
// ESTADO
// =====================================================
//
// "idle" = andando normalmente
// "destroy" = caindo/destruindo

enemy_state = "idle";


// =====================================================
// MOVIMENTO
// =====================================================

// Direção inicial.
// -1 = esquerda
//  1 = direita
move_dir = -1;

move_spd = 1.7;

hsp = 0;
vsp = 0;

grv = 0.25;
max_fall_spd = 4;


// =====================================================
// HIT / FLASH
// =====================================================

hit_flash_timer = 0;


// =====================================================
// DESTRUIÇÃO / EXPLOSÃO
// =====================================================

// Tempo mínimo antes de explodir quando cai.
destroy_fall_timer = 0;
destroy_fall_timer_max = 18;

// Sprite da explosão final.
death_explosion_sprite = spr_explosion_damage1;

// Ajuste da posição da explosão.
death_explosion_offset_x = 0;
death_explosion_offset_y = -24;


// =====================================================
// MOVIMENTO DURANTE A MORTE
// =====================================================
//
// Quando toma dano fraco e morre,
// ele continua um pouco para frente,
// mas sem causar dano no player.

death_hsp = 0;
death_hsp_spd = 1.2;
death_decel = 0.04;
// Som da explosão quando o enemy1 morre.
// Troque para snd_explosion2, snd_explosion3 etc. se quiser.
death_sound = snd_explosion1;


// =====================================================
// MÁSCARA
// =====================================================
//
// Usa a máscara do sprite idle enquanto está vivo
// e também durante a queda para reconhecer o chão.

mask_index = spr_idle;

