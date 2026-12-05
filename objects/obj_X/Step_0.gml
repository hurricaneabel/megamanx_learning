// obj_X - Step Event
// Movimento horizontal + gravidade + pulo + colisão vertical + tiro carregado + aura + dash.

// =====================================================
// INTRO / INÍCIO DE FASE
// =====================================================
//
// Enquanto intro_active for true,
// o jogador não controla o personagem.
// O código normal do Step não roda.

if (intro_active)
{
    // Trava qualquer movimento.
    hsp = 0;
    vsp = 0;

    is_dashing = false;
    is_wall_sliding = false;

    // =====================================================
    // DESCENDO DO ALTO
    // =====================================================

    if (intro_state == "fall")
    {
        // Sprite usado enquanto ele desce.
        // Por enquanto usamos jump_air como placeholder.
        if (sprite_index != spr_X_telep_start)
        {
            sprite_index = spr_X_telep_start;
            image_index = 0;
        }

        image_speed = 0.25;

        // Desce em direção ao ponto final.
        y += intro_fall_spd;

        // Chegou no chão/ponto final.
        if (y >= intro_ground_y)
        {
            y = intro_ground_y;

            intro_state = "land";
            intro_land_timer = intro_land_timer_max;

            sprite_index = spr_land;
            image_index = 0;
            image_speed = 0.35;

            // Som de pouso, se quiser.
            audio_play_sound(snd_land, 1, false);
        }
    }


    // =====================================================
    // ANIMAÇÃO DE CHEGADA
    // =====================================================

else if (intro_state == "land")
{
    if (sprite_index != spr_X_start_anim)
    {
        sprite_index = spr_X_start_anim;
        image_index = 0;
    }

    // Diminui somente a animação de chegada.
    image_xscale = facing * intro_land_scale;
    image_yscale = intro_land_scale;


    // =====================================================
    // ANIMAÇÃO TOCANDO UMA VEZ
    // =====================================================

    if (image_index < image_number - 1)
    {
        // Enquanto ainda não chegou no último frame,
        // deixa a animação tocar normalmente.
        image_speed = 0.35;
    }
    else
    {
        // Chegou no último frame.
        // Trava nele para não ficar em loop.
        image_index = image_number - 1;
        image_speed = 0;

        // Agora começa a contar o tempo para liberar o controle.
        intro_land_timer--;

        if (intro_land_timer <= 0)
        {
            intro_active = false;
            intro_state = "done";

            state = "idle";

            sprite_index = spr_idle;
            image_index = 0;
            image_speed = 0.25;

            // Volta o personagem para o tamanho normal.
            image_xscale = facing;
            image_yscale = 1;

            on_ground = place_meeting(x, y + 1, obj_solid);
        }
    }
}

    // Impede o resto do Step de rodar enquanto a intro acontece.
    exit;
}


// =====================================================
// VIDA / INVENCIBILIDADE DO PLAYER
// =====================================================

if (player_invul_timer > 0)
{
    player_invul_timer--;
}

if (player_hit_flash_timer > 0)
{
    player_hit_flash_timer--;
}

// =====================================================
// 1. GUARDAR SE ESTAVA NO CHÃO ANTES
// =====================================================

was_on_ground = on_ground;


// =====================================================
// 2. LER INPUT DO JOGADOR
// =====================================================
//
// Aqui juntamos teclado + controle.
// Se apertar no teclado ou no controle, funciona do mesmo jeito.


// =====================================================
// 2A. VERIFICAR CONTROLE
// =====================================================

var pad_connected = gamepad_is_connected(gamepad_id);


// =====================================================
// 2B. MOVIMENTO PELO TECLADO
// =====================================================

var key_left_keyboard  = keyboard_check(vk_left)  || keyboard_check(ord("A"));
var key_right_keyboard = keyboard_check(vk_right) || keyboard_check(ord("D"));


// =====================================================
// 2C. MOVIMENTO PELO CONTROLE
// =====================================================

var pad_left  = false;
var pad_right = false;

if (pad_connected)
{
    // Analógico esquerdo horizontal.
    var axis_x = gamepad_axis_value(gamepad_id, gp_axislh);

    if (axis_x < -gamepad_deadzone)
    {
        pad_left = true;
    }

    if (axis_x > gamepad_deadzone)
    {
        pad_right = true;
    }

    // D-Pad.
    if (gamepad_button_check(gamepad_id, gp_padl))
    {
        pad_left = true;
    }

    if (gamepad_button_check(gamepad_id, gp_padr))
    {
        pad_right = true;
    }
}


// =====================================================
// 2D. MOVIMENTO FINAL
// =====================================================

var key_left  = key_left_keyboard  || pad_left;
var key_right = key_right_keyboard || pad_right;

var move_input = key_right - key_left;


// =====================================================
// 2E. PULO
// =====================================================
//
// Teclado:
// Espaço ou Z
//
// Controle Xbox:
// A

var key_jump_keyboard          = keyboard_check(vk_space) || keyboard_check(ord("Z"));
var key_jump_pressed_keyboard  = keyboard_check_pressed(vk_space) || keyboard_check_pressed(ord("Z"));
var key_jump_released_keyboard = keyboard_check_released(vk_space) || keyboard_check_released(ord("Z"));

var key_jump_pad          = false;
var key_jump_pressed_pad  = false;
var key_jump_released_pad = false;

if (pad_connected)
{
    key_jump_pad          = gamepad_button_check(gamepad_id, gp_face1);
    key_jump_pressed_pad  = gamepad_button_check_pressed(gamepad_id, gp_face1);
    key_jump_released_pad = gamepad_button_check_released(gamepad_id, gp_face1);
}

var key_jump          = key_jump_keyboard          || key_jump_pad;
var key_jump_pressed  = key_jump_pressed_keyboard  || key_jump_pressed_pad;
var key_jump_released = key_jump_released_keyboard || key_jump_released_pad;


// =====================================================
// 2F. TIRO / CARREGAMENTO
// =====================================================
//
// Teclado:
// X
//
// Controle Xbox:
// X

var key_shoot_keyboard          = keyboard_check(ord("X"));
var key_shoot_pressed_keyboard  = keyboard_check_pressed(ord("X"));
var key_shoot_released_keyboard = keyboard_check_released(ord("X"));

var key_shoot_pad          = false;
var key_shoot_pressed_pad  = false;
var key_shoot_released_pad = false;

if (pad_connected)
{
    key_shoot_pad          = gamepad_button_check(gamepad_id, gp_face3);
    key_shoot_pressed_pad  = gamepad_button_check_pressed(gamepad_id, gp_face3);
    key_shoot_released_pad = gamepad_button_check_released(gamepad_id, gp_face3);
}

var key_shoot          = key_shoot_keyboard          || key_shoot_pad;
var key_shoot_pressed  = key_shoot_pressed_keyboard  || key_shoot_pressed_pad;
var key_shoot_released = key_shoot_released_keyboard || key_shoot_released_pad;


// =====================================================
// 2G. DASH
// =====================================================
//
// Teclado:
// C ou Shift
//
// Controle Xbox:
// B ou RB

var key_dash_keyboard          = keyboard_check(ord("C")) || keyboard_check(vk_shift);
var key_dash_pressed_keyboard  = keyboard_check_pressed(ord("C")) || keyboard_check_pressed(vk_shift);
var key_dash_released_keyboard = keyboard_check_released(ord("C")) || keyboard_check_released(vk_shift);

var key_dash_pad          = false;
var key_dash_pressed_pad  = false;
var key_dash_released_pad = false;

if (pad_connected)
{
    key_dash_pad = 
        gamepad_button_check(gamepad_id, gp_face2) ||
        gamepad_button_check(gamepad_id, gp_shoulderr);

    key_dash_pressed_pad = 
        gamepad_button_check_pressed(gamepad_id, gp_face2) ||
        gamepad_button_check_pressed(gamepad_id, gp_shoulderr);

    key_dash_released_pad = 
        gamepad_button_check_released(gamepad_id, gp_face2) ||
        gamepad_button_check_released(gamepad_id, gp_shoulderr);
}

var key_dash          = key_dash_keyboard          || key_dash_pad;
var key_dash_pressed  = key_dash_pressed_keyboard  || key_dash_pressed_pad;
var key_dash_released = key_dash_released_keyboard || key_dash_released_pad;

// =====================================================
// 2H. BUFFER DO DASH
// =====================================================
//
// Se o dash está sendo segurado ou foi apertado,
// guarda por alguns frames.

if (key_dash || key_dash_pressed)
{
    dash_input_buffer = dash_input_buffer_max;
}
else
{
    if (dash_input_buffer > 0)
    {
        dash_input_buffer--;
    }
}


// =====================================================
// 3. VERIFICAR SE ESTÁ NO CHÃO
// =====================================================

on_ground = place_meeting(x, y + 1, obj_solid);


// =====================================================
// 4. COYOTE TIME
// =====================================================

if (on_ground)
{
    coyote_time = coyote_time_max;
}
else
{
    coyote_time--;
}


// =====================================================
// 5. JUMP BUFFER
// =====================================================

if (key_jump_pressed)
{
    jump_buffer = jump_buffer_max;
}
else
{
    jump_buffer--;
}


// =====================================================
// 6. VIRAR O PERSONAGEM
// =====================================================

// Só deixa virar quando NÃO está dando dash
// e NÃO está no impulso do wall jump.
if (!is_dashing && wall_jump_timer <= 0 && dash_wall_jump_timer <= 0 && move_input != 0)
{
    facing = move_input;
}


// =====================================================
// 7. DASH
// =====================================================

if (dash_cooldown > 0)
{
    dash_cooldown--;
}

// Começa o dash.
// Por enquanto, só pode dar dash no chão.
if (key_dash_pressed && on_ground && !is_dashing && dash_cooldown <= 0)
{
    is_dashing = true;

    dash_timer = dash_timer_max;
    dash_min_timer = dash_min_timer_max;

    dash_dir = facing;

    hsp = dash_dir * dash_spd;
    vsp = 0;

    state = "dash";
	audio_play_sound(snd_dash, 1, false);


    // =====================================================
    // EFEITO: DASH SPARK
    // =====================================================
    //
    // Efeito rápido que aparece atrás do X quando ativa o dash.

    var spark_x = x - dash_dir * 18;
    var spark_y = y - 8;

    var spark = instance_create_layer(spark_x, spark_y, layer, obj_X_effect);
    spark.sprite_index = spr_dash_spark;
    spark.image_index = 0;
    spark.image_speed = 0.45;
    spark.image_xscale = -dash_dir;

    // Deixa o efeito atrás do player.
    spark.depth = depth + 10;
}

// Enquanto está dando dash.
if (is_dashing)
{
    dash_timer--;

    if (dash_min_timer > 0)
    {
        dash_min_timer--;
    }

    // Mantém velocidade fixa durante o dash.
    hsp = dash_dir * dash_spd;

    var can_cancel_dash = dash_min_timer <= 0;

    // Depois do tempo mínimo, soltar o botão cancela o dash.
    if ((can_cancel_dash && !key_dash) || dash_timer <= 0)
    {
        is_dashing = false;
        dash_cooldown = dash_cooldown_max;

        // Se ainda está segurando a direção do dash,
        // volta para velocidade normal de corrida em vez de cortar seco.
        if (move_input == dash_dir)
        {
            hsp = dash_dir * move_spd;
        }
    }
	
	    // =====================================================
    // EFEITO: DASH SMOKE
    // =====================================================
    //
    // Cria fumaça de tempos em tempos enquanto está dashando.

    dash_smoke_timer--;

    if (dash_smoke_timer <= 0)
    {
        dash_smoke_timer = dash_smoke_timer_max;

        var smoke_x = x - dash_dir * 14;
        var smoke_y = y - 4;

        var smoke = instance_create_layer(smoke_x, smoke_y, layer, obj_X_effect);
        smoke.sprite_index = spr_dash_smoke;
        smoke.image_index = 0;
        smoke.image_speed = 0.40;

        smoke.image_xscale = dash_dir;

        // Movimento leve para trás.
        smoke.hsp = -dash_dir * 0.25;
        smoke.vsp = 0;

        smoke.fade = 0.03;
        smoke.depth = depth + 10;
    }
}

// Atualiza o lado do sprite.
if (is_dashing)
{
    image_xscale = dash_dir;
}
else
{
    image_xscale = facing;
}


// =====================================================
// 8. TIRO CARREGADO
// =====================================================

if (shoot_cooldown > 0)
{
    shoot_cooldown--;
}

if (shoot_timer > 0)
{
    shoot_timer--;
}

// Começou a segurar o botão de tiro.
if (key_shoot_pressed && shoot_cooldown <= 0)
{
    is_charging = true;
    charge_time = 0;

    // Reseta o sistema de som do carregamento.
    charge_sound_state = 0;
    charge_start_sound_id = -1;
    charge_loop_sound_id = -1;
}

// Enquanto segura, aumenta o carregamento.
if (is_charging && key_shoot)
{
    charge_time++;

    if (charge_time > charge_time_max)
    {
        charge_time = charge_time_max;
    }


    // =====================================================
    // SOM DO CARREGAMENTO DO BUSTER
    // =====================================================
    //
    // Primeiro toca snd_charging_start uma vez.
    // Quando ele termina, começa snd_charging_loop em loop.

    if (charge_time >= charge_sound_start_time && charge_sound_state == 0)
    {
        charge_start_sound_id = audio_play_sound(snd_charging_start, 1, false);
        charge_sound_state = 1;
    }

    if (charge_sound_state == 1)
    {
        if (charge_start_sound_id != -1)
        {
            if (!audio_is_playing(charge_start_sound_id))
            {
                charge_loop_sound_id = audio_play_sound(snd_charging_loop, 1, true);
                charge_sound_state = 2;
            }
        }
    }
}


// =====================================================
// 9. AURA DE CARREGAMENTO
// =====================================================
//
// A aura NÃO aparece no shot1.
// spr_X_charging1 = aura do shot2 verde
// spr_X_charging2 = aura do shot3 carregado padrão
// spr_X_charging3 = aura futura do upgrade de buster

if (is_charging && key_shoot && charge_time >= charge_shot2_time)
{
    var aura_level = 1;

    if (has_buster_upgrade && charge_time >= charge_shot4_time)
    {
        aura_level = 3;
    }
    else if (charge_time >= charge_shot3_time)
    {
        aura_level = 2;
    }
    else
    {
        aura_level = 1;
    }

    if (!instance_exists(charge_aura))
    {
        charge_aura = instance_create_layer(x, y - 32, layer, obj_X_charging);
        charge_aura.owner = id;
        charge_aura.base_scale = charge_aura_scale;
        charge_aura.depth = -100;
    }

    charge_aura.charge_level = aura_level;
}
else
{
    if (instance_exists(charge_aura))
    {
        with (charge_aura)
        {
            instance_destroy();
        }

        charge_aura = noone;
    }
}



// =====================================================
// 10. SOLTOU O BOTÃO: DISPARA
// =====================================================

if (is_charging && key_shoot_released)
{
    // Decide o nível do tiro.
    var shot_level = 1;

    if (has_buster_upgrade && charge_time >= charge_shot4_time)
    {
        // Ainda não temos shot4 pronto.
        // Por enquanto, ele cai para shot3 para evitar bug.
        shot_level = 3;
    }
    else if (charge_time >= charge_shot3_time)
    {
        shot_level = 3;
    }
    else if (charge_time >= charge_shot2_time)
    {
        shot_level = 2;
    }
    else
    {
        shot_level = 1;
    }


	// =====================================================
	// POSIÇÃO DO BUSTER
	// =====================================================
	//
	// O buster fica em posições diferentes dependendo da animação.
	// Lembrete importante:
	// y - 18 = mais baixo
	// y - 22 = mais alto
	//
	// Então, se o tiro está saindo baixo, AUMENTE o offset_y.


	// =====================================================
	// POSIÇÃO BASE - IDLE SHOOT
	// =====================================================

	var shot_offset_x = 19;
	var shot_offset_y = 18;

	var flash_offset_x = 5;
	var flash_offset_y = 18;


	// =====================================================
	// ANDANDO / RUN SHOOT
	// =====================================================
	//
	// Se andando o tiro estava baixo,
	// usamos um valor mais alto.

	if (on_ground && move_input != 0 && !is_dashing)
	{
	    shot_offset_y = 21;
	    flash_offset_y = 21;
	}


	// =====================================================
	// DASH SHOOT
	// =====================================================
	//
	// Se no dash o tiro também está baixo,
	// subimos um pouco.

	if (is_dashing)
	{
	    shot_offset_y = 14;
	    flash_offset_y = 14;
	}


	// =====================================================
	// JUMP / FALL SHOOT
	// =====================================================
	//
	// Se pulando ou caindo o tiro está baixo,
	// subimos também.

	if (!on_ground)
	{
	    shot_offset_y = 25;
	    flash_offset_y = 25;
	}


	// =====================================================
	// WALL SLIDE / WALL JUMP SHOOT
	// =====================================================
	//
	// Por enquanto deixei igual ao pulo.
	// Se depois ficar estranho na parede,
	// ajustamos separado.

	if (state == "wall_slide" || state == "wall_jump" || state == "dash_wall_jump")
	{
	    shot_offset_y = 21;
	    flash_offset_y = 21;
	}


	// =====================================================
	// DIREÇÃO DO TIRO
	// =====================================================
	//
	// Normalmente o tiro vai para o lado que o X está olhando.
	// Mas no wall slide, o sprite está virado para a parede,
	// então o tiro precisa sair para fora da parede.

	var shoot_dir = facing;

	if (is_wall_sliding)
	{
	    shoot_dir = -wall_dir;
	}
	
	
	// =====================================================
	// POSIÇÃO FINAL DO TIRO E DO FLASH
	// =====================================================

	var shot_x = x + shoot_dir * shot_offset_x;
	var shot_y = y - shot_offset_y;

	var flash_x = x + shoot_dir * flash_offset_x;
	var flash_y = y - flash_offset_y;


    // =====================================================
    // CRIAR FLASH DO BUSTER
    // =====================================================

    if (shot_level == 2)
    {
        var flash2 = instance_create_layer(flash_x, flash_y, layer, obj_X_shot_flash);
        flash2.sprite_index = spr_X_shot2_flash;
        flash2.dir = shoot_dir;
        flash2.image_xscale = shoot_dir;
    }
    else if (shot_level == 3)
    {
        var flash3 = instance_create_layer(flash_x, flash_y, layer, obj_X_shot_flash);
        flash3.sprite_index = spr_X_shot3_flash;
        flash3.dir = shoot_dir;
        flash3.image_xscale = shoot_dir;
    }


		// =====================================================
		// CRIAR PROJÉTIL
		// =====================================================

		var shot = instance_create_layer(shot_x, shot_y, layer, obj_X_projectile);

		shot.dir = shoot_dir;
		shot.image_xscale = shoot_dir;


		// =====================================================
		// CONFIGURAR TIRO PELO NÍVEL
		// =====================================================

		if (shot_level == 1)
		{
		    shot.sprite_index = spr_X_shot1;
		    shot.mask_index = -1;
		    shot.hit_sprite = spr_X_shot1_hit;

		    shot.spd = 7;
		    shot.damage = 1;
		    shot.hit_offset = 8;

		    shot.hit_sound = snd_smallhit;
		}
		else if (shot_level == 2)
		{
		    shot.sprite_index = spr_X_shot2;
		    shot.mask_index = -1;
		    shot.hit_sprite = spr_X_shot2_hit;

		    shot.spd = 8;
		    shot.damage = 2;
		    shot.hit_offset = 12;

		    shot.hit_sound = snd_bighit;
		}
		else if (shot_level == 3)
		{
		    shot.sprite_index = spr_X_shot3;
		    shot.mask_index = -1;
		    shot.hit_sprite = spr_X_shot3_hit;

		    shot.spd = 8.5;
		    shot.damage = 3;
		    shot.hit_offset = 16;

		    shot.hit_sound = snd_bighit;
		}


		// =====================================================
		// NEON SHOT
		// =====================================================
		//
		// Qualquer tiro disparado durante o dash recebe bônus.
		//
		// shot1 normal = dano 1
		// shot1 no dash = NEON dano 2
		//
		// shot2 normal = dano 2
		// shot2 no dash = NEON dano 3
		//
		// shot3 normal = dano 3
		// shot3 no dash = NEON dano 4

		shot.is_neon_shot = false;

		// Por padrão, só tiro carregado atravessa inimigo fraco.
		shot.pierce_weak_enemies = false;

		if (shot_level >= 2)
		{
		    shot.pierce_weak_enemies = true;
		}

		if (is_dashing)
		{
		    shot.is_neon_shot = true;

		    // Bônus de dano do Neon Shot.
		    shot.damage += 1;

		    // Todo tiro com Neon pode atravessar inimigos fracos se matar.
		    shot.pierce_weak_enemies = true;
		}


		// =====================================================
		// SOM DE IMPACTO DO BUSTER
		// =====================================================
		//
		// Depois do Neon, recalculamos o som de impacto.
		// Assim shot1 no dash vira NEON damage 2 e usa snd_bighit.

		if (shot.damage >= 2)
		{
		    shot.hit_sound = snd_bighit;
		}
		else
		{
		    shot.hit_sound = snd_smallhit;
		}


		shot.image_index = 0;
	// =====================================================
	// SOM DO TIRO
	// =====================================================

	if (shot_level == 1)
	{
	    audio_play_sound(snd_shot1, 1, false);
	}
	else if (shot_level == 2)
	{
	    audio_play_sound(snd_shot2, 1, false);
	}
	else if (shot_level == 3)
	{
	    audio_play_sound(snd_shot3, 1, false);
	}


    // Ativa pose de tiro.
    shoot_timer = shoot_timer_max;

    // Cooldown.
    shoot_cooldown = shoot_cooldown_max;

// Para de carregar.
is_charging = false;
charge_time = 0;


// =====================================================
// PARAR SOM DO CARREGAMENTO
// =====================================================
//
// Para tanto o som inicial quanto o loop,
// dependendo de qual estiver tocando no momento.

if (charge_start_sound_id != -1)
{
    audio_stop_sound(charge_start_sound_id);
    charge_start_sound_id = -1;
}

if (charge_loop_sound_id != -1)
{
    audio_stop_sound(charge_loop_sound_id);
    charge_loop_sound_id = -1;
}

charge_sound_state = 0;

    // Remove a aura quando o tiro é disparado.
    if (instance_exists(charge_aura))
    {
        with (charge_aura)
        {
            instance_destroy();
        }

        charge_aura = noone;
    }
}

// Enquanto shoot_timer estiver ativo, o X usa sprites de tiro.
is_shooting = shoot_timer > 0;


// =====================================================
// 11. MOVIMENTO HORIZONTAL
// =====================================================
//
// Controle horizontal equilibrado:
//
// - No chão: movimento normal.
// - No ar subindo: responde bem.
// - No ar caindo: acelera menos para facilitar pouso.
// - Dash wall jump: permite velocidade maior.
// - Wall jump normal: não vira quase um dash.

if (!is_dashing && wall_jump_lock_timer <= 0 && dash_wall_jump_lock_timer <= 0)
{
    if (move_input != 0)
    {
        var current_accel = accel;
        var current_turn_accel = turn_accel;
        var current_max_spd = move_spd;

        // =================================================
        // CONTROLE NO AR
        // =================================================

        if (!on_ground)
        {
            // Subindo.
            if (vsp < 0)
            {
                current_accel = air_accel;
                current_turn_accel = air_turn_accel;
                current_max_spd = air_max_spd;
            }
            // Caindo.
            else
            {
                current_accel = fall_air_accel;
                current_turn_accel = fall_air_turn_accel;
                current_max_spd = air_max_spd;
            }

            // Durante dash wall jump, deixa ter velocidade maior.
            if (dash_wall_jump_timer > 0)
            {
                current_max_spd = dash_air_max_spd;
            }
        }

        // Se está tentando virar para o lado oposto,
        // usa aceleração de virada.
        if (hsp != 0 && sign(hsp) != move_input)
        {
            current_accel = current_turn_accel;
        }

        hsp += move_input * current_accel;

        // Limita velocidade horizontal.
        hsp = clamp(hsp, -current_max_spd, current_max_spd);
    }
    else
    {
        if (on_ground)
        {
            if (abs(hsp) <= decel)
            {
                hsp = 0;
            }
            else
            {
                hsp -= sign(hsp) * decel;
            }
        }
        else
        {
            // No ar, desaceleração bem leve.
            if (abs(hsp) <= air_decel)
            {
                hsp = 0;
            }
            else
            {
                hsp -= sign(hsp) * air_decel;
            }
        }
    }
}


// =====================================================
// 12. PULO
// =====================================================
//
// Pulo normal.
// Se pular durante o dash no chão, mantém o impulso do dash,
// mas NÃO usa sprite de dash wall jump.
// O sprite spr_dash_wall_jump fica reservado só para pulo da parede.

if (jump_buffer > 0 && coyote_time > 0)
{
    // Verifica se o pulo começou durante um dash no chão.
    var started_from_dash = is_dashing;

    if (started_from_dash)
    {
        // Cancela o estado de dash,
        // mas mantém a velocidade horizontal do dash.
        is_dashing = false;
        dash_timer = 0;
        dash_min_timer = 0;

        hsp = dash_dir * dash_spd;
    }

    vsp = jump_spd;
	// Som do pulo.
	audio_play_sound(snd_jump, 1, false);

    jump_buffer = 0;
    coyote_time = 0;

    on_ground = false;

    // Mesmo se veio do dash, usa animação normal de pulo.
    sprite_index = spr_jump_start;
    image_index = 0;
    image_speed = 0.35;

    jump_start_timer = jump_start_timer_max;

    state = "jump_start";
	jump_type = "normal";
}


// =====================================================
// 13. PULO CURTO / JUMP CUT
// =====================================================
//
// Se soltar o botão de pulo enquanto ainda está subindo,
// corta a velocidade vertical.
//
// Isso permite:
// toque rápido = pulo baixo
// segurar botão = pulo alto
//
// Também funciona para:
// - pulo normal
// - wall jump
// - dash wall jump

if (key_jump_released && vsp < 0)
{
    // =====================================================
    // DASH WALL JUMP CUT
    // =====================================================

    if (jump_type == "dash_wall")
    {
        vsp *= dash_wall_jump_cut;

        if (vsp < dash_wall_jump_cut_limit)
        {
            vsp = dash_wall_jump_cut_limit;
        }
    }

    // =====================================================
    // WALL JUMP CUT
    // =====================================================

    else if (jump_type == "wall")
    {
        vsp *= wall_jump_cut;

        if (vsp < wall_jump_cut_limit)
        {
            vsp = wall_jump_cut_limit;
        }
    }

    // =====================================================
    // PULO NORMAL CUT
    // =====================================================

    else
    {
        vsp *= jump_cut;

        if (vsp < jump_cut_limit)
        {
            vsp = jump_cut_limit;
        }
    }
}


// =====================================================
// 14. GRAVIDADE
// =====================================================
//
// Subindo usa uma gravidade.
// Caindo usa outra.
// Isso evita aquela sensação de cair pesado/acelerado demais.

if (vsp < 0)
{
    vsp += rise_grv;
}
	else
{
    vsp += fall_grv;
}

if (vsp > max_fall_spd)
{
    vsp = max_fall_spd;
}


// =====================================================
// 15. WALL SLIDE / WALL JUMP / DASH WALL JUMP
// =====================================================
//
// Essa parte controla:
// - wall slide
// - wall jump
// - dash wall jump
// - coyote time da parede
// - pequena trava inicial do wall jump
//
// Importante:
// wall_jump_timer controla a ANIMAÇÃO.
// wall_jump_lock_timer controla a TRAVA DO CONTROLE.
// =====================================================


// =====================================================
// 15A. DIMINUIR TIMERS
// =====================================================

// Timer da animação do wall jump normal.
if (wall_jump_timer > 0)
{
    wall_jump_timer--;
}

// Timer da animação do dash wall jump.
if (dash_wall_jump_timer > 0)
{
    dash_wall_jump_timer--;
}

// Timer que permite pular alguns frames depois de sair da parede.
if (wall_coyote_time > 0)
{
    wall_coyote_time--;
}

// Timer curto que trava o controle após wall jump normal.
if (wall_jump_lock_timer > 0)
{
    wall_jump_lock_timer--;
}

// Timer curto que trava o controle após dash wall jump.
if (dash_wall_jump_lock_timer > 0)
{
    dash_wall_jump_lock_timer--;
}


// =====================================================
// 15B. VERIFICAR PAREDES
// =====================================================

var touching_wall_right = place_meeting(x + 1, y, obj_solid);
var touching_wall_left  = place_meeting(x - 1, y, obj_solid);

// 1 = parede na direita
// -1 = parede na esquerda
var touching_wall_dir = 0;

if (touching_wall_right)
{
    touching_wall_dir = 1;
}
else if (touching_wall_left)
{
    touching_wall_dir = -1;
}


// =====================================================
// 15C. WALL COYOTE TIME
// =====================================================
//
// Se está no ar e tocou uma parede,
// guarda essa parede por alguns frames.
// Isso permite pular mesmo se você soltar a direção
// ou apertar para o lado oposto.

if (!on_ground
&& touching_wall_dir != 0
&& vsp >= 0
&& !is_dashing
&& wall_jump_lock_timer <= 0
&& dash_wall_jump_lock_timer <= 0)
{
    last_wall_dir = touching_wall_dir;
    wall_coyote_time = wall_coyote_time_max;
}


// =====================================================
// 15D. VERIFICAR SE ESTÁ PRESSIONANDO CONTRA A PAREDE
// =====================================================

var pressing_wall = false;

if (touching_wall_dir != 0 && move_input == touching_wall_dir)
{
    pressing_wall = true;
}


// =====================================================
// 15E. RESETAR WALL SLIDE
// =====================================================

is_wall_sliding = false;
wall_dir = 0;


// =====================================================
// 15F. WALL SLIDE
// =====================================================
//
// Só desliza se:
// - está no ar
// - está caindo
// - não está dashando
// - encostou na parede
// - está pressionando contra a parede
// - não está na travinha inicial do wall jump

if (!on_ground
&& vsp > 0
&& !is_dashing
&& wall_jump_lock_timer <= 0
&& dash_wall_jump_lock_timer <= 0)
{
    if (touching_wall_dir != 0 && pressing_wall)
    {
        is_wall_sliding = true;
        wall_dir = touching_wall_dir;

        // Limita a velocidade da queda na parede.
        if (vsp > wall_slide_spd)
        {
            vsp = wall_slide_spd;
        }

        // Mantém o sprite do jeito que você ajustou.
        facing = wall_dir;
        image_xscale = facing;
		
		// =====================================================
		// EFEITO: WALL SLIDE SMOKE
		// =====================================================

		wall_smoke_timer--;

		if (wall_smoke_timer <= 0)
		{
		    wall_smoke_timer = wall_smoke_timer_max;

		    repeat (2)
		    {
		        var smoke_x = x + wall_dir * 13;
		        var smoke_y = y - 30 + irandom_range(-10, 14);

		        var wall_smoke = instance_create_layer(smoke_x, smoke_y, layer, obj_X_effect);
		        wall_smoke.sprite_index = spr_wall_smoke;
		        wall_smoke.image_index = 0;
		        wall_smoke.image_speed = 0.28;

		        wall_smoke.image_xscale = wall_dir;

		        wall_smoke.hsp = random_range(-0.05, 0.05);
		        wall_smoke.vsp = random_range(0.45, 0.85);

		        wall_smoke.fade = 0.03;
		        wall_smoke.depth = depth + 10;
		    }
		}
    }
}


// =====================================================
// 15G. PODE FAZER WALL JUMP?
// =====================================================

var can_wall_jump = false;

if (!on_ground)
{
    if (is_wall_sliding || wall_coyote_time > 0)
    {
        can_wall_jump = true;
    }
}


// =====================================================
// 15H. WALL JUMP / DASH WALL JUMP
// =====================================================

if (can_wall_jump && jump_buffer > 0)
{
    // Usa a última parede registrada.
    var jump_wall_dir = last_wall_dir;

    // Segurança: se não tiver parede salva, usa a parede atual.
    if (jump_wall_dir == 0)
    {
        jump_wall_dir = wall_dir;
    }
// Decide se será wall jump normal ou dash wall jump.
// Usa botão atual + buffer do dash.
	var wants_dash_wall_jump = key_dash || key_dash_pressed || dash_input_buffer > 0;

    // Cancela estados anteriores.
    is_wall_sliding = false;
    is_dashing = false;

    dash_timer = 0;
    dash_min_timer = 0;

    // Evita consumir pulo normal junto.
    jump_buffer = 0;
    coyote_time = 0;
    wall_coyote_time = 0;


    // =====================================================
    // 15H-1. DASH WALL JUMP
    // =====================================================
    //
    // Se o dash foi segurado/apertado recentemente,
    // usa o dash wall jump.

    if (wants_dash_wall_jump)
    {
       
// =====================================================
    // EFEITO: WALL KICK
    // =====================================================
    //
    // Aparece somente quando faz DASH WALL JUMP.

    var kick_x = x + jump_wall_dir * 12;
    var kick_y = y - 22;

    var kick = instance_create_layer(kick_x, kick_y, layer, obj_X_effect);
    kick.sprite_index = spr_wall_kick;
    kick.image_index = 0;
    kick.image_speed = 0.25;

    kick.image_xscale = jump_wall_dir;

    kick.hsp = 0;
    kick.vsp = 0;

    kick.fade = 0;
    kick.depth = depth + 10;


    // Timer da animação.
    wall_jump_timer = wall_jump_timer_max;
    dash_wall_jump_timer = dash_wall_jump_timer_max;

    // Trava curtinha do controle.
    wall_jump_lock_timer = 0;
    dash_wall_jump_lock_timer = dash_wall_jump_lock_timer_max;

	if (move_input == -jump_wall_dir)
	{
		   hsp = -jump_wall_dir * dash_wall_jump_hsp;
	}
	else
	{
		   hsp = -jump_wall_dir * dash_wall_jump_hsp_neutral;
	}

		vsp = dash_wall_jump_vsp;

        sprite_index = spr_dash_wall_jump;
        image_index = 0;
        image_speed = 0.35;

        state = "dash_wall_jump";
		dash_input_buffer = 0;
		jump_type = "dash_wall";
		// Som do dash wall jump.
		audio_play_sound(snd_jump, 1, false);
		audio_play_sound(snd_dash, 1, false);
    }


    // =====================================================
    // 15H-2. WALL JUMP NORMAL
    // =====================================================

    else
    {
        // Timer da animação.
        wall_jump_timer = wall_jump_timer_max;
        dash_wall_jump_timer = 0;

        // Trava curtinha do controle.
        wall_jump_lock_timer = wall_jump_lock_timer_max;
        dash_wall_jump_lock_timer = 0;

		// Impulso do wall jump normal.
		// Se estiver segurando para longe da parede, usa impulso completo.
		// Se não estiver segurando direção, usa impulso pequeno.

		if (move_input == -jump_wall_dir)
		{
		    hsp = -jump_wall_dir * wall_jump_hsp;
		}
		else
		{
		    hsp = -jump_wall_dir * wall_jump_hsp_neutral;
		}

		vsp = wall_jump_vsp;

        sprite_index = spr_wall_jump;
        image_index = 0;
        image_speed = 0.35;

        state = "wall_jump";
		// Som do wall jump.
		audio_play_sound(snd_jump, 1, false);
		jump_type = "wall";
    }

    // Mantém o sprite do jeito que você ajustou.
    facing = jump_wall_dir;
    image_xscale = facing;
}


// =====================================================
// 16. COLISÃO HORIZONTAL
// =====================================================

if (hsp != 0)
{
    if (place_meeting(x + hsp, y, obj_solid))
    {
        while (!place_meeting(x + sign(hsp), y, obj_solid))
        {
            x += sign(hsp);
        }

        hsp = 0;
    }
}

x += hsp;


// =====================================================
// 17. COLISÃO VERTICAL
// =====================================================

if (vsp != 0)
{
    if (place_meeting(x, y + vsp, obj_solid))
    {
        while (!place_meeting(x, y + sign(vsp), obj_solid))
        {
            y += sign(vsp);
        }

        vsp = 0;
    }
}

y += vsp;


// =====================================================
// DANO POR ENCOSTAR EM INIMIGO
// =====================================================

if (player_invul_timer <= 0)
{
    var enemy_touch = instance_place(x, y, obj_enemy_parent);

    if (enemy_touch != noone)
    {
        var enemy_can_damage = true;

        if (variable_instance_exists(enemy_touch, "can_damage_player"))
        {
            enemy_can_damage = enemy_touch.can_damage_player;
        }

        if (enemy_can_damage)
        {
            var dmg = 1;

            if (variable_instance_exists(enemy_touch, "contact_damage"))
            {
                dmg = enemy_touch.contact_damage;
            }

            player_hp -= dmg;

            player_invul_timer = player_invul_timer_max;
            player_hit_flash_timer = 10;

            show_debug_message("Player HP: " + string(player_hp));
        }
    }
}

// =====================================================
// 18. ATUALIZAR CHÃO DEPOIS DO MOVIMENTO
// =====================================================

on_ground = place_meeting(x, y + 1, obj_solid);

var just_landed = (!was_on_ground && on_ground);
	if (just_landed)
	{
    audio_play_sound(snd_land, 1, false);
	}
	if (on_ground)
	{
	    jump_type = "none";
	}


// =====================================================
// 19. ANIMAÇÃO BÁSICA + TIRO
// =====================================================
//
// Essa parte NÃO controla física.
// Ela só escolhe qual sprite o X vai usar.
//
// Ordem de prioridade no ar:
// 1. Dash wall jump
// 2. Wall jump normal
// 3. Wall slide
// 4. Pulo normal subindo
// 5. Queda
//
// Ordem de prioridade no chão:
// 1. Land
// 2. Dash
// 3. Animação de land terminando
// 4. Run
// 5. Idle
// =====================================================


// =====================================================
// 19A. ANIMAÇÕES NO AR
// =====================================================

if (!on_ground)
{
    // =====================================================
    // 19A-1. DASH WALL JUMP
    // =====================================================
    //
    // Usa quando o X pula da parede segurando dash.
    // Essa animação tem prioridade sobre wall_jump normal.

    if (dash_wall_jump_timer > 0)
    {
        var spr_dash_wall_jump_final = spr_dash_wall_jump;

        if (is_shooting)
        {
            spr_dash_wall_jump_final = spr_dash_wall_jump_shoot;
        }

        if (sprite_index != spr_dash_wall_jump_final)
        {
            sprite_index = spr_dash_wall_jump_final;
            image_index = 0;
        }

        image_speed = 0.35;
        state = "dash_wall_jump";
    }


    // =====================================================
    // 19A-2. WALL JUMP NORMAL
    // =====================================================
    //
    // Usa quando o X pula da parede sem segurar dash.

    else if (wall_jump_timer > 0)
    {
        var spr_wall_jump_final = spr_wall_jump;

        if (is_shooting)
        {
            spr_wall_jump_final = spr_wall_jump_shoot;
        }

        if (sprite_index != spr_wall_jump_final)
        {
            sprite_index = spr_wall_jump_final;
            image_index = 0;
        }

        image_speed = 0.35;
        state = "wall_jump";
    }


    // =====================================================
    // 19A-3. WALL SLIDE
    // =====================================================
    //
    // Usa enquanto o X está escorregando na parede.

    else if (is_wall_sliding)
    {
        var spr_wall_slide_final = spr_wall_slide;

        if (is_shooting)
        {
            spr_wall_slide_final = spr_wall_slide_shoot;
        }

        if (sprite_index != spr_wall_slide_final)
        {
            sprite_index = spr_wall_slide_final;
            image_index = 0;
        }

        // Se o sprite tiver só 1 frame, deixe 0.
        // Se tiver mais frames e quiser animar, teste 0.15 ou 0.2.
        image_speed = 0;

        state = "wall_slide";
    }


    // =====================================================
    // 19A-4. PULO NORMAL / SUBINDO
    // =====================================================
    //
    // Usa quando o X está subindo normalmente.

    else if (vsp < 0)
    {
        var spr_jump_start_final = spr_jump_start;

        if (is_shooting)
        {
            spr_jump_start_final = spr_jump_start_shoot;
        }

        var spr_jump_air_final = spr_jump_air;

        if (is_shooting)
        {
            spr_jump_air_final = spr_jump_air_shoot;
        }

        // Começo do pulo.
        if (state == "jump_start" && jump_start_timer > 0)
        {
            if (sprite_index != spr_jump_start_final)
            {
                sprite_index = spr_jump_start_final;
                image_index = 0;
            }

            image_speed = 0.35;
            jump_start_timer--;
        }

        // Depois do começo do pulo, usa sprite no ar.
        else
        {
            if (sprite_index != spr_jump_air_final)
            {
                sprite_index = spr_jump_air_final;
                image_index = 0;
            }

            image_speed = 0.25;
            state = "jump";
        }
    }


    // =====================================================
    // 19A-5. CAINDO
    // =====================================================
    //
    // Usa quando o X está no ar e vsp >= 0.

    else
    {
        var spr_fall_final = spr_fall;

        if (is_shooting)
        {
            spr_fall_final = spr_fall_shoot;
        }

        // A animação de queda toca uma vez
        // e depois fica parada no último frame.
        if (sprite_index != spr_fall_final)
        {
            sprite_index = spr_fall_final;
            image_index = 0;
            image_speed = 0.5;
        }
        else
        {
            if (image_index >= image_number - 1)
            {
                image_index = image_number - 1;
                image_speed = 0;
            }
            else
            {
                image_speed = 0.5;
            }
        }

        state = "fall";
    }
}


// =====================================================
// 19B. ANIMAÇÕES NO CHÃO
// =====================================================

else
{
    // =====================================================
    // 19B-1. COMEÇOU A TOCAR NO CHÃO
    // =====================================================
	// Só toca land se o X pousou quase parado.
	// Se ele pousou correndo, já vai direto para run/idle.
	if (just_landed && !is_dashing && move_input == 0 && abs(hsp) < 0.6)
	{
	    state = "land";
	    land_timer = land_timer_max;

	    sprite_index = spr_land;
	    image_index = 0;
	    image_speed = 0.35;
	}


    // =====================================================
    // 19B-2. DASH NO CHÃO
    // =====================================================
    //
    // Enquanto estiver dashando no chão, usa sprite de dash.

    if (is_dashing)
    {
        var spr_dash_final = spr_dash;

        if (is_shooting)
        {
            spr_dash_final = spr_dash_shoot;
        }

	if (sprite_index != spr_dash_final)
	{
	    // Guarda o frame atual antes de trocar o sprite.
	    var old_dash_frame = image_index;

	    sprite_index = spr_dash_final;

	    // Mantém o frame equivalente no sprite novo.
	    // Isso evita piscar para o primeiro frame ao trocar
	    // entre spr_dash e spr_dash_shoot.
	    image_index = min(old_dash_frame, image_number - 1);
	}

	if (image_index >= image_number - 1)
	{
	    image_index = image_number - 1;
	    image_speed = 0;
	}
	else
	{
	    image_speed = 0.55;
	}

        state = "dash";
    }


    // =====================================================
    // 19B-3. ANIMAÇÃO DE LAND
    // =====================================================
    //
    // Depois que encosta no chão, toca a animação curta de pouso.

    else if (state == "land" && land_timer > 0)
    {
        var spr_land_final = spr_land;

        if (is_shooting)
        {
            spr_land_final = spr_land_shoot;
        }

        if (sprite_index != spr_land_final)
        {
            sprite_index = spr_land_final;
            image_index = 0;
        }

        image_speed = 0.35;
        land_timer--;

        if (land_timer <= 0)
        {
            if (move_input != 0)
            {
                state = "run";
            }
            else
            {
                state = "idle";
            }
        }
    }


	// =====================================================
	// 19B-4. CORRENDO
	// =====================================================
	//
	// Se está no chão e apertando esquerda/direita.
	// Aqui mantemos o frame atual da corrida ao trocar
	// entre spr_run e spr_run_shoot.
	// Isso evita a animação voltar sempre para o primeiro frame
	// quando o X começa a atirar andando.

	else if (move_input != 0)
	{
	    var spr_run_final = spr_run;

	    if (is_shooting)
	    {
	        spr_run_final = spr_run_shoot;
	    }

	    if (sprite_index != spr_run_final)
	    {
	        // Guarda o frame atual antes de trocar o sprite.
	        var old_run_frame = image_index;

	        sprite_index = spr_run_final;

	        // Mantém o frame equivalente no novo sprite.
	        // O min evita erro caso um sprite tenha menos frames que o outro.
	        image_index = min(old_run_frame, image_number - 1);
	    }

	    image_speed = 0.35;
	    state = "run";
	}


    // =====================================================
    // 19B-5. PARADO
    // =====================================================
    //
    // Se está no chão e sem apertar movimento.

    else
    {
        var spr_idle_final = spr_idle;

        if (is_shooting)
        {
            spr_idle_final = spr_idle_shoot;
        }

        if (sprite_index != spr_idle_final)
        {
            sprite_index = spr_idle_final;
            image_index = 0;
        }

        image_speed = 0.25;
        state = "idle";
    }
}

// =====================================================
// SEGURANÇA DO SOM DE CARREGAMENTO
// =====================================================
//
// Se por algum motivo não estiver mais carregando,
// para qualquer som de charge.

if (!is_charging && charge_sound_state != 0)
{
    if (charge_start_sound_id != -1)
    {
        audio_stop_sound(charge_start_sound_id);
        charge_start_sound_id = -1;
    }

    if (charge_loop_sound_id != -1)
    {
        audio_stop_sound(charge_loop_sound_id);
        charge_loop_sound_id = -1;
    }

    charge_sound_state = 0;
}

// =====================================================
// LIMITES DO PLAYER NA ARENA
// =====================================================

var arena_camera = instance_find(obj_camera, 0);

if (arena_camera != noone && arena_camera.arena_lock_active && arena_camera.arena_limits_ready)
{
    var left_limit = arena_camera.arena_player_left_limit;
    var right_limit = arena_camera.arena_player_right_limit;

    // Segurança contra limites inválidos.
    if (right_limit > left_limit)
    {
        // Limite esquerdo.
        if (bbox_left < left_limit)
        {
            x += left_limit - bbox_left;

            if (hsp < 0)
            {
                hsp = 0;
            }
        }
        // Limite direito.
        else if (bbox_right > right_limit)
        {
            x -= bbox_right - right_limit;

            if (hsp > 0)
            {
                hsp = 0;
            }
        }
    }
}
