// obj_enemy3 - Create Event
// Inimigo que detecta o player, prepara ataque,
// escolhe entre attack1/attack2, executa e volta para idle.


// =====================================================
// SPRITES
// =====================================================
// Atenção: mantive "atack" porque seus sprites estão escritos assim.

spr_idle         = spr_enemy_3_idle;
spr_attack_pose  = spr_enemy_3_atack_pose;
spr_attack1      = spr_enemy_3_atack1;
spr_attack2      = spr_enemy_3_atack2;
spr_back_idle    = spr_enemy_3_back_idle;

sprite_index = spr_idle;
image_index = 0;
image_speed = 0.12;


// =====================================================
// STATUS
// =====================================================

hp = 15;
damage = 1;

can_be_hit = true;
can_be_pierced_on_death = true;
hit_flash_timer = 0;


// =====================================================
// DANO NO PLAYER
// =====================================================

contact_damage = 2;
can_damage_player = true;

// =====================================================
// ESTADOS
// =====================================================
//
// idle
// attack_pose
// attack1
// attack2
// back_idle

enemy_state = "idle";


// =====================================================
// DETECÇÃO DO PLAYER
// =====================================================

detect_dist_x = 130;
detect_dist_y = 120;

attack_cooldown = 0;
attack_cooldown_max = 180;


// =====================================================
// DIREÇÃO
// =====================================================
//
// 1 = player está à direita
// -1 = player está à esquerda
//
// No Step vamos usar image_xscale = -facing,
// porque pelo que você testou o sprite fica correto assim.

facing = -1;
image_xscale = -facing;


// =====================================================
// CONTROLE DOS ATAQUES
// =====================================================

attack_choice = 0;
attack_timer = 0;

shot1_fired_a = false;
shot1_fired_b = false;

shock_fired_a = false;
shock_fired_b = false;



// =====================================================
// MODO DE TESTE DOS ATAQUES
// =====================================================
//
// false = escolhe attack1 ou attack2 aleatoriamente
// true  = usa somente o attack2 / choque

test_only_shock = false;


// =====================================================
// CONTROLE ESPECIAL DO ATTACK 2 / CHOQUE
// =====================================================
//
// O sprite spr_enemy_3_atack2 já mostra o choque saindo.
// Quando chegar no frame certo, criamos os 2 projéteis
// juntos, mas com pequena diferença de posição e animação.

shock_spawn_frame = 5;

// Distância entre os dois choques.
shock_gap = 18;

// Depois que cria os choques, espera só um pouco
// antes de voltar para back_idle.
shock_after_spawn_wait = 14;


// =====================================================
// VELOCIDADES DAS ANIMAÇÕES
// =====================================================
//
// Idle pode ficar em loop.
// Os ataques vão tocar uma vez e travar no último frame
// até o tempo mínimo terminar.

idle_anim_speed = 0.12;
attack_pose_anim_speed = 0.15;
attack1_anim_speed = 0.15;
attack2_anim_speed = 0.55;
back_idle_anim_speed = 0.15;


// =====================================================
// CONTROLE ESPECIAL DO ATTACK 1 / MÍSSEIS
// =====================================================
//
// O attack1 vai rodar a animação duas vezes:
// 1ª vez: lança o primeiro míssil
// espera um pouco
// 2ª vez: lança o segundo míssil
// depois volta para back_idle.

missile_phase = 0;

// Em qual momento da animação o míssil sai.
// Quanto maior, mais tarde o míssil sai.
missile_fire_time = 8;

// Tempo mínimo para deixar a animação attack1 rodar.
missile_anim_min_time = 18;

// Intervalo entre o primeiro e o segundo míssil.
missile_between_time = 35;

// Pequena pausa depois do segundo míssil antes de voltar.
missile_after_second_wait = 6;

missile_wait_timer = 0;

// =====================================================
// TEMPO DOS DISPAROS
// =====================================================
//
// Controla em qual frame do ataque cada projétil sai.

missile_shot1_time = 12;
missile_shot2_time = 30;

shock_shot1_time = 10;
shock_shot2_time = 16;



// =====================================================
// TEMPO MÍNIMO DOS ESTADOS
// =====================================================
//
// Mesmo se a animação terminar rápido,
// o inimigo espera esse tempo antes de mudar de estado.
// Isso deixa o comportamento menos "seco".

attack_pose_end_time = 35;
attack1_end_time = 70;
attack2_end_time = 45;
back_idle_end_time = 35;


// =====================================================
// POSIÇÕES DOS PROJÉTEIS
// =====================================================
//
// Ajuste esses valores olhando no jogo.

missile_offset_x = 10;
missile_offset_y1 = -30;
missile_offset_y2 = -30;

shock_offset_x = 20;
shock_offset_y = -2;

// =====================================================
// EXPLOSÃO DE MORTE
// =====================================================

death_explosion_sprite = spr_explosion_damage1;

// Ajuste a posição da explosão.
// Como a origem do inimigo provavelmente está embaixo,
// usamos Y negativo para aparecer no corpo.
death_explosion_offset_x = 14;
death_explosion_offset_y = -25;

// Som da explosão quando o enemy3 morre.
death_sound = snd_explosion2;


