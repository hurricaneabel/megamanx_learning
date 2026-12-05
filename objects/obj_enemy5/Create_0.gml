// obj_enemy5 - Create Event
// Inimigo voador que solta uma massa para quebrar o chão.


// =====================================================
// SPRITES
// =====================================================

spr_idle       = spr_enemy5_idle;
spr_move       = spr_enemy5_move;
spr_preatk1    = spr_enemy5_preatk1;
spr_preatk2    = spr_enemy5_preatk2;
spr_atk        = spr_enemy5_atk;
spr_during_atk = spr_enemy5_during_atk;

sprite_index = spr_idle;
image_index = 0;
image_speed = 1;


// =====================================================
// STATUS
// =====================================================

hp = 2.5	;
dead_now = false;

can_be_hit = true;
can_be_pierced_on_death = true;
can_damage_player = true;
contact_damage = 2;

hit_flash_timer = 0;

death_explosion_sprite = spr_explosion_damage1;
death_explosion_offset_x = 0;
death_explosion_offset_y = -16;
death_sound = snd_explosion2;


// =====================================================
// ESTADOS
// =====================================================
//
// "idle"
// "move"
// "preatk1"
// "preatk2"
// "release"
// "during_atk"
// "return_idle"

enemy_state = "idle";

state_timer = 0;


// =====================================================
// TEMPOS
// =====================================================

idle_time = 120;
move_time = 160;
preatk1_time = 50;
preatk2_time = 12;
during_atk_time = 100;


// =====================================================
// MOVIMENTO
// =====================================================

start_x = x;
start_y = y;

move_dir = 1;
move_spd = 0.55;
move_range = 68;

float_timer = 0;
float_amount = 0.35;


// =====================================================
// MASSA
// =====================================================

mass = noone;
mass_spawned = false;

mass_offset_x = 0;
mass_offset_y = 28;

enemy5_mass_returned = false;


// =====================================================
// PUXÃO PARA BAIXO
// =====================================================

enemy5_pull_timer = 0;
enemy5_pull_timer_max = 12;
enemy5_pull_spd = 1.2;

// =====================================================
// PUXÃO DA MASSA
// =====================================================
//
// Quanto mais a massa desce, mais o inimigo abaixa.
// Isso deixa parecido com o original.

mass_pull_amount = 0;
mass_pull_max = 0;

// Quanto ele pode descer no máximo.
// Pode aumentar para 38 ou 42 depois.
mass_pull_max = 50;

// Quanto da descida da massa vira puxão no enemy.
// Valor baixo = puxão mais sutil.
mass_pull_ratio = 1;

// Suavização descendo e subindo.
mass_pull_down_smooth = 0.08;
mass_pull_up_smooth = 0.18;


// Ponto onde a massa começou a descer.
mass_pull_start_y = y;

// =====================================================
// MOVIMENTO / FLUTUAÇÃO SUTIL
// =====================================================

start_x = x;
start_y = y;

// Posição base usada para o movimento lateral.
base_x = x;
base_y = y;

move_dir = -1;

// Bem lento, parecido com o original.
move_spd = 0.8;

// Ele não anda muito longe.
move_range = 85;


// =====================================================
// TREMILIQUE / CALIBRAÇÃO
// =====================================================

tremble_x = 0;
tremble_y = 0;

tremble_timer = 0;
tremble_timer_max = 5;

// Só 1 pixel de tremida.
tremble_amount = 1;


// =====================================================
// RETORNO PARA O ALTO
// =====================================================

return_up_spd = 0.25;

// =====================================================
// MOVIMENTO RANDOMIZADO
// =====================================================
//
// O enemy5 não vai sempre para o mesmo ponto.
// Ele escolhe um alvo dentro de uma área pequena.

move_target_x = x;
move_target_y = y;

// Quanto ele pode variar horizontalmente a partir do ponto inicial.
move_range = 64;

// Pequena variação vertical, para não ficar robótico.
move_y_range = 6;

// Distância mínima para considerar que chegou no alvo.
move_target_dist = 1.5;

// Velocidade lenta, estilo original.
move_spd = 0.25;
move_y_spd = 0.12;

// =====================================================
// ATIVAÇÃO POR PROXIMIDADE DO PLAYER
// =====================================================
//
// O enemy5 só começa o ciclo de ataque quando o X
// estiver perto o suficiente.

activation_dist_x = 450;
activation_dist_y = 400;

// =====================================================
// REAÇÃO A TIRO DURANTE ATAQUE
// =====================================================

was_hit = false;
force_drop_mass = false;
drop_mass_on_body_hit = true;

// =====================================================
// CABO DA MASSA
// =====================================================
//
// Ponto onde o cabo sai do enemy5.
cable_offset_x = 0;
cable_offset_y = -5;

// =====================================================
// MASSA AO MORRER
// =====================================================
//
// Quando o enemy5 morre, ele tem chance de soltar a massa.
// A massa cai e quebra o chão usando a lógica normal dela.

death_drop_mass_chance = 0.50;

// Usado quando a massa foi destruída por tiro.
// Nesse caso não queremos criar outra massa na morte.
skip_death_mass_drop = false;

