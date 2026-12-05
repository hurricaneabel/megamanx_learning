// obj_enemy5_spikeball - Create Event
// Massa/espinho que o enemy5 solta para quebrar o chão.

sprite_index = spr_enemy5_atk_spikeball;
image_index = 0;
image_speed = 0.20;

mask_index = spr_enemy5_atk_spikeball;


// =====================================================
// DONO
// =====================================================
//
// O enemy5 vai preencher isso quando criar a massa.

owner = noone;


// =====================================================
// ESTADO
// =====================================================
//
// "fall"    = descendo
// "impact"  = bateu no chão
// "retract" = voltando para o enemy5

spike_state = "fall";


// =====================================================
// MOVIMENTO
// =====================================================

vsp = 0;
grv = 0.35;
max_fall_spd = 7;

retract_spd = 1.5;


// =====================================================
// ATAQUE AO CHÃO
// =====================================================

floor_damage = 3;

impact_timer = 0;
impact_timer_max = 12;


// =====================================================
// POSIÇÃO DE RETORNO
// =====================================================
//
// Como a origem da massa deve estar no topo da corda,
// ela volta para perto da parte de baixo do enemy5.

return_offset_x = 0;
return_offset_y = 18;

// Dano base da massa no chão.
// Agora o dano real será sorteado no impacto.
floor_damage = 1;

// Randomização do dano no chão.
// 1 = quebra pouco
// 2 = quebra médio
// 3 = quebra forte/total
random_floor_damage = true;

// =====================================================
// STATUS DA MASSA
// =====================================================

hp = 1;

can_be_hit = true;
hit_flash_timer = 0;

can_damage_player = true;
contact_damage = 2;

death_explosion_sprite = spr_explosion_damage1;
death_sound = snd_explosion2;


// =====================================================
// ATRAVESSAR CHÃO QUEBRADO
// =====================================================

pierce_timer = 0;
pierce_timer_max = 18;
pierce_fall_spd = 4.5;

// false = massa normal volta para o enemy5
// true = massa caiu solta e não volta
drop_mode = false;


// =====================================================
// DANO NO CHÃO
// =====================================================

floor_damage = 1;
random_floor_damage = true;

// =====================================================
// ÁREA REAL DE IMPACTO NO CHÃO
// =====================================================
//
// A massa só quebra o chão se o centro inferior dela
// bater em cima do obj_breakable_floor.

impact_half_w = 2;
impact_extra_y = 1;

// =====================================================
// CABO DINÂMICO
// =====================================================
//
// Ponto onde o cabo prende na bola.

cable_ball_offset_x = 0;
cable_ball_offset_y = -8;

cable_width = 3;