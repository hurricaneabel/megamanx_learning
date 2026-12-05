// obj_X - Create Event
// Variáveis iniciais do personagem.
// Versão limpa, sem blocos duplicados.


// =====================================================
// CONTROLE / GAMEPAD
// =====================================================

// Controle 0 geralmente é o primeiro controle conectado.
gamepad_id = 0;

// Zona morta do analógico.
// Evita o personagem andar sozinho se o analógico estiver levemente torto.
gamepad_deadzone = 0.25;


// =====================================================
// MÁSCARA DE COLISÃO
// =====================================================

mask_index = spr_X_mask;


// =====================================================
// SPRITES DO PERSONAGEM
// =====================================================

// Sprites no chão.
spr_idle        = spr_X_idle;
spr_idle_blink  = spr_X_idle_blink;
spr_idle_shoot  = spr_X_idle_shoot;

spr_run_start   = spr_X_run_start;
spr_run         = spr_X_run;
spr_run_shoot   = spr_X_run_shoot;

spr_dash        = spr_X_dash;
spr_dash_shoot  = spr_X_dash_shoot;

// Sprites no ar.
spr_jump_start       = spr_X_jump_start;
spr_jump_start_shoot = spr_X_jump_start_shoot;

spr_jump_air       = spr_X_jump_air;
spr_jump_air_shoot = spr_X_jump_air_shoot;

spr_fall       = spr_X_fall;
spr_fall_shoot = spr_X_fall_shoot;

spr_land       = spr_X_land;
spr_land_shoot = spr_X_land_shoot;

// Sprites de parede.
spr_dash_wall_jump       = spr_X_dash_wall_jump;
spr_dash_wall_jump_shoot = spr_X_dash_wall_jump_shoot;

spr_wall_jump       = spr_X_wall_jump;
spr_wall_jump_shoot = spr_X_wall_jump_shoot;

spr_wall_slide       = spr_X_wall_slide;
spr_wall_slide_shoot = spr_X_wall_slide_shoot;


// =====================================================
// SPRITE INICIAL
// =====================================================

sprite_index = spr_idle;
image_speed = 0.20;


// =====================================================
// VIDA / DANO DO PLAYER
// =====================================================

player_hp = 16;

// Invencibilidade curta depois de tomar dano.
player_invul_timer = 0;
player_invul_timer_max = 60;

// Flash visual depois de tomar dano.
player_hit_flash_timer = 0;

// =====================================================
// MOVIMENTO HORIZONTAL NO CHÃO
// =====================================================

hsp = 0;

// Velocidade máxima andando/correndo.
move_spd = 2.40;

// Aceleração no chão.
accel = 0.35;

// Desaceleração no chão.
decel = 1.2;

// Aceleração para virar de direção no chão.
turn_accel = 1.0;


// =====================================================
// MOVIMENTO VERTICAL / PULO
// =====================================================

vsp = 0;

// Gravidade antiga.
// Está aqui só como referência/caso algum trecho antigo ainda use.
// A parte nova da gravidade usa rise_grv e fall_grv.
grv = 0.40;

// Gravidade enquanto sobe.
rise_grv = 0.36;

// Gravidade enquanto cai.
fall_grv = 0.30;

// Velocidade máxima de queda.
max_fall_spd = 5.4;

// Força do pulo.
jump_spd = -6;

// Corte do pulo ao soltar o botão.
// Menor = pulo curto mais baixo.
jump_cut = 0.25;

// Limite máximo depois do corte.
// Quanto mais perto de 0, mais curto fica o pulo.
jump_cut_limit = -1.1;


// =====================================================
// COYOTE TIME DO CHÃO
// =====================================================

coyote_time_max = 5;
coyote_time = 0;


// =====================================================
// JUMP BUFFER
// =====================================================

jump_buffer_max = 4;
jump_buffer = 0;


// =====================================================
// ESTADOS DO PERSONAGEM
// =====================================================

on_ground = false;
was_on_ground = false;

facing = 1;

state = "idle";


// =====================================================
// CONTROLE DE ANIMAÇÕES ESPECIAIS
// =====================================================

run_start_timer = 0;
run_start_timer_max = 4;

jump_start_timer = 0;
jump_start_timer_max = 5;

land_timer = 0;
land_timer_max = 4;


// =====================================================
// TIRO / CARREGAMENTO
// =====================================================

is_shooting = false;

shoot_timer = 0;
shoot_timer_max = 16;

shoot_cooldown = 0;
shoot_cooldown_max = 2;

is_charging = false;
charge_time = 0;

// shot1 = toque rápido
// shot2 = tiro pequeno verde
// shot3 = tiro carregado padrão
// shot4 = futuro upgrade da cápsula
charge_shot2_time = 38;
charge_shot3_time = 97;

has_buster_upgrade = false;
charge_shot4_time = 120;

charge_time_max = 200;

// Aura visual do carregamento.
charge_aura = noone;

// Tamanho da aura.
charge_aura_scale = 0.62;


// =====================================================
// BUFFER DO DASH
// =====================================================
//
// Ajuda o dash wall jump a ativar mesmo se o botão de dash
// foi apertado/segurado poucos frames antes do pulo.

dash_input_buffer = 0;
dash_input_buffer_max = 6;


// =====================================================
// DASH
// =====================================================

is_dashing = false;

dash_timer = 0;
dash_timer_max = 29;

dash_spd = 4.5;

dash_cooldown = 0;
dash_cooldown_max = 3;

dash_dir = 1;

// Tempo mínimo de dash.
// Evita que um toque muito rápido cancele o dash instantaneamente.
dash_min_timer = 0;
dash_min_timer_max = 5;


// =====================================================
// CONTROLE NO AR
// =====================================================
//
// Controle horizontal no ar.
// A ideia é:
// - conseguir reposicionar no ar;
// - não acelerar demais durante a queda;
// - deixar dash wall jump diferente do wall jump normal.

// Controle enquanto está subindo.
air_accel = 0.42;
air_turn_accel = 1.15;

// Controle enquanto está caindo.
// Menor que o controle subindo para facilitar pouso preciso.
fall_air_accel = 0.28;
fall_air_turn_accel = 1.25;

// Velocidade máxima horizontal normal no ar.
air_max_spd = 3;

// Velocidade máxima especial durante dash wall jump.
dash_air_max_spd = 4.8;

// Arrasto leve no ar quando solta a direção.
air_decel = 0.025;


// =====================================================
// WALL SLIDE / WALL JUMP
// =====================================================

// Está escorregando na parede?
is_wall_sliding = false;

// Direção da parede.
// 1 = parede na direita
// -1 = parede na esquerda
wall_dir = 0;

// Última parede tocada.
// Usado para permitir pular entre paredes mesmo soltando a direção por alguns frames.
last_wall_dir = 0;

// Velocidade máxima de queda durante wall slide.
wall_slide_spd = 0.82;

// Wall jump normal.
// Mais curto e controlável.
wall_jump_hsp = 2;
wall_jump_vsp = -7.0;

// Timer visual/animação do wall jump normal.
// Não deve ser usado para travar controle.
wall_jump_timer = 0;
wall_jump_timer_max = 5;

// Tipo de pulo atual.
// "normal", "wall", "dash_wall" ou "none".
jump_type = "none";

// Corte do wall jump normal.
wall_jump_cut = 0.18;
wall_jump_cut_limit = -1.3;

// Corte do dash wall jump.
// Deixa um pouco mais alto que o wall jump normal.
dash_wall_jump_cut = 0.25;
dash_wall_jump_cut_limit = -1.7;

// Impulso pequeno quando faz wall jump sem segurar direção.
wall_jump_hsp_neutral = 0.5;

// Impulso pequeno quando faz dash wall jump sem segurar direção.
dash_wall_jump_hsp_neutral = 1;

// =====================================================
// WALL COYOTE TIME
// =====================================================
//
// Permite fazer wall jump alguns frames depois de sair da parede.

wall_coyote_time = 0;
wall_coyote_time_max = 8;


// =====================================================
// DASH WALL JUMP
// =====================================================
//
// Pulo da parede segurando/apertando dash.
// Deve ser mais longo que o wall jump normal.

dash_wall_jump_hsp = 4.0;
dash_wall_jump_vsp = -7.8;

// Timer visual/animação do dash wall jump.
dash_wall_jump_timer = 0;
dash_wall_jump_timer_max = 8;


// =====================================================
// TRAVA CURTA DO WALL JUMP
// =====================================================
//
// A animação pode durar mais,
// mas o controle volta rápido.
//
// Se sentir delay no ar:
// - reduza wall_jump_lock_timer_max
// - mantenha dash_wall_jump_lock_timer_max baixo

wall_jump_lock_timer = 0;
wall_jump_lock_timer_max = 1;

dash_wall_jump_lock_timer = 0;
dash_wall_jump_lock_timer_max = 0;


// =====================================================
// EFEITOS VISUAIS
// =====================================================

// Sprites dos efeitos.
spr_dash_smoke      = spr_X_dash_smoke;
spr_dash_spark      = spr_X_dash_spark;
spr_wall_smoke      = spr_X_wall_slide_smoke;
spr_wall_kick       = spr_X_wall_kick;

// Timers para não criar fumaça todo frame.
dash_smoke_timer = 5;
dash_smoke_timer_max = 6;

wall_smoke_timer = 0;
wall_smoke_timer_max = 10;



// =====================================================
// SOM DO CARREGAMENTO DO BUSTER
// =====================================================
//
// snd_charging_start = começo do carregamento, toca uma vez.
// snd_charging_loop  = parte contínua, fica em loop.

charge_start_sound_id = -1;
charge_loop_sound_id = -1;

// 0 = nenhum som
// 1 = tocando o início do carregamento
// 2 = tocando o loop do carregamento
charge_sound_state = 0;

// Espera alguns frames antes de tocar o som.
// Isso evita tocar charge em tiro muito rápido.
charge_sound_start_time = 8;


// =====================================================
// INTRO / INÍCIO DE FASE
// =====================================================
//
// O X começa acima do ponto onde você colocou ele na room,
// desce como se fosse um raio,
// toca animação de pouso,
// e depois libera o controle.

intro_active = true;

// Estados possíveis:
// "fall" = descendo do alto
// "land" = animação de chegada
// "done" = controle liberado
intro_state = "fall";

// Guarda a posição final onde o X deve aparecer.
// Ou seja: coloque o obj_X na room exatamente onde ele deve pousar.
intro_ground_y = y;

// Começa acima da posição final.
intro_start_y = y - 320;

// Velocidade de descida.
intro_fall_spd = 12;

// Tempo parado na animação de chegada.
intro_land_timer = 10;
intro_land_timer_max = 30;

// Escala visual usada somente na animação de chegada.
// 1 = tamanho normal
// 0.9 = um pouco menor
// 0.8 = menor
intro_land_scale = 0.249;

// Move o X para o alto no começo.
y = intro_start_y;

// Garante que ele comece sem movimento.
hsp = 0;
vsp = 0;