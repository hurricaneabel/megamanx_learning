// obj_enemy3 - Step Event
// Máquina de estados do inimigo:
// idle -> attack_pose -> attack1/attack2 -> back_idle -> idle


// =====================================================
// TIMERS GERAIS
// =====================================================

if (hit_flash_timer > 0)
{
    hit_flash_timer--;
}

if (attack_cooldown > 0)
{
    attack_cooldown--;
}


// =====================================================
// MORTE SIMPLES POR ENQUANTO
// =====================================================

if (hp <= 0)
{
    // Impede tomar mais dano no mesmo momento da morte.
    can_be_hit = false;


    // =====================================================
    // EXPLOSÃO AO DESTRUIR O INIMIGO
    // =====================================================

    var fx = instance_create_layer(
        x + death_explosion_offset_x,
        y + death_explosion_offset_y,
        layer,
        obj_X_projectile_hit
    );

    fx.sprite_index = death_explosion_sprite;
    fx.image_index = 0;
    fx.image_speed = 0.35;

	// Som da explosão do enemy3.
	audio_play_sound(death_sound, 1, false);

    // Remove o inimigo.
    instance_destroy();
    exit;
}


// =====================================================
// DETECTAR PLAYER
// =====================================================

var player = instance_find(obj_X, 0);
var player_seen = false;

if (player != noone)
{
    var dx = player.x - x;
    var dy = abs(player.y - y);

    if (abs(dx) <= detect_dist_x && dy <= detect_dist_y)
    {
        player_seen = true;

        if (dx != 0)
        {
            facing = sign(dx);
        }
    }
}


// Pelo que você testou, assim o sprite fica virado certo.
image_xscale = -facing;


// =====================================================
// ESTADO: IDLE
// =====================================================

if (enemy_state == "idle")
{
    if (sprite_index != spr_idle)
    {
        sprite_index = spr_idle;
        image_index = 0;
    }

    image_speed = idle_anim_speed;


    // Se viu o player e pode atacar, começa a preparação.
    if (player_seen && attack_cooldown <= 0)
    {
        enemy_state = "attack_pose";

        sprite_index = spr_attack_pose;
        image_index = 0;
        image_speed = 0;

        attack_timer = 0;

        // Escolhe entre attack1 e attack2.
// Escolhe o ataque.
// Para teste, força somente o ataque de choque.
if (test_only_shock)
{
    attack_choice = 2;
}
else
{
    attack_choice = irandom_range(1, 2);
}

        // Reseta controle dos ataques.
        missile_phase = 0;
        missile_wait_timer = 0;

        shot1_fired_a = false;
        shot1_fired_b = false;

        shock_fired_a = false;
        shock_fired_b = false;
    }
}


// =====================================================
// ESTADO: ATTACK POSE
// =====================================================
//
// Toca a animação de preparação uma vez.
// Depois escolhe attack1 ou attack2.

else if (enemy_state == "attack_pose")
{
    if (sprite_index != spr_attack_pose)
    {
        sprite_index = spr_attack_pose;
        image_index = 0;
    }

    image_speed = 0;
    attack_timer++;


    // Anima manualmente sem loop.
    if (image_index < image_number - 1)
    {
        image_index += attack_pose_anim_speed;

        if (image_index > image_number - 1)
        {
            image_index = image_number - 1;
        }
    }


    // Depois que a animação terminou e cumpriu o tempo mínimo,
    // entra no ataque escolhido.
    if (image_index >= image_number - 1 && attack_timer >= attack_pose_end_time)
    {
        attack_timer = 0;

		//TRANSIÇÃO PARA ATTACK 2
        if (attack_choice == 1)
        {
            // =====================================================
            // VAI PARA ATTACK 1 / MÍSSEIS
            // =====================================================

            enemy_state = "attack1";

            sprite_index = spr_attack1;
            image_index = 0;
            image_speed = 0;

            attack_timer = 0;

            // O attack1 vai rodar em fases:
            // phase 1 = anima e lança míssil 1
            // phase 2 = espera
            // phase 3 = anima de novo e lança míssil 2
            // phase 4 = finaliza
            missile_phase = 1;
            missile_wait_timer = 0;

            shot1_fired_a = false;
            shot1_fired_b = false;
        }
		else
		{
		    // =====================================================
		    // VAI PARA ATTACK 2 / CHOQUE - 
		    // =====================================================

		    enemy_state = "attack2";

		    sprite_index = spr_attack2;
		    image_index = 0;
		    image_speed = 0;

		    attack_timer = 0;

		    shock_fired_a = false;
		    shock_fired_b = false;
		}
    }
}


// =====================================================
// ESTADO: ATTACK 1
// =====================================================
//
// Roteiro:
// phase 1 = roda attack1 e lança míssil 1
// phase 2 = espera um pequeno timer
// phase 3 = roda attack1 de novo e lança míssil 2
// phase 4 = espera um pouco e volta para back_idle

else if (enemy_state == "attack1")
{
    if (sprite_index != spr_attack1)
    {
        sprite_index = spr_attack1;
        image_index = 0;
    }

    image_speed = 0;


    // Segurança: se entrou sem fase definida, começa pela fase 1.
    if (missile_phase <= 0)
    {
        missile_phase = 1;

        attack_timer = 0;
        image_index = 0;

        shot1_fired_a = false;
        shot1_fired_b = false;
    }


    // =====================================================
    // PHASE 1: PRIMEIRA ANIMAÇÃO + PRIMEIRO MÍSSIL
    // =====================================================

    if (missile_phase == 1)
    {
        attack_timer++;


        // Anima manualmente sem loop.
        if (image_index < image_number - 1)
        {
            image_index += attack1_anim_speed;

            if (image_index > image_number - 1)
            {
                image_index = image_number - 1;
            }
        }


        // Lança o primeiro míssil.
        if (!shot1_fired_a && attack_timer >= missile_fire_time)
        {
            shot1_fired_a = true;

            var m1 = instance_create_layer(
                x + facing * missile_offset_x,
                y + missile_offset_y1,
                layer,
                obj_enemy3_missile
            );

            m1.dir = facing;
        }


        // Terminou a primeira animação.
        if (image_index >= image_number - 1 && attack_timer >= missile_anim_min_time)
        {
            missile_phase = 2;

            missile_wait_timer = missile_between_time;
            attack_timer = 0;
        }
    }


    // =====================================================
    // PHASE 2: PAUSA ENTRE OS MÍSSEIS
    // =====================================================

    else if (missile_phase == 2)
    {
        // Fica parado no último frame.
        image_index = image_number - 1;

        missile_wait_timer--;

        if (missile_wait_timer <= 0)
        {
            // Reinicia a animação para o segundo míssil.
            missile_phase = 3;

            image_index = 0;
            attack_timer = 0;
        }
    }


    // =====================================================
    // PHASE 3: SEGUNDA ANIMAÇÃO + SEGUNDO MÍSSIL
    // =====================================================

    else if (missile_phase == 3)
    {
        attack_timer++;


        // Anima manualmente de novo, sem loop.
        if (image_index < image_number - 1)
        {
            image_index += attack1_anim_speed;

            if (image_index > image_number - 1)
            {
                image_index = image_number - 1;
            }
        }


        // Lança o segundo míssil.
        if (!shot1_fired_b && attack_timer >= missile_fire_time)
        {
            shot1_fired_b = true;

            var m2 = instance_create_layer(
                x + facing * missile_offset_x,
                y + missile_offset_y2,
                layer,
                obj_enemy3_missile
            );

            m2.dir = facing;
        }


        // Terminou a segunda animação.
        if (image_index >= image_number - 1 && attack_timer >= missile_anim_min_time)
        {
            missile_phase = 4;

            missile_wait_timer = missile_after_second_wait;
            attack_timer = 0;
        }
    }


    // =====================================================
    // PHASE 4: FINALIZA ATTACK1
    // =====================================================

    else if (missile_phase == 4)
    {
        image_index = image_number - 1;

        missile_wait_timer--;

        if (missile_wait_timer <= 0)
        {
            enemy_state = "back_idle";

            sprite_index = spr_back_idle;
            image_index = 0;
            image_speed = 0;

            attack_timer = 0;
            missile_phase = 0;
        }
    }
}


// =====================================================
// ESTADO: ATTACK 2
// =====================================================
//
// O sprite do inimigo já mostra o choque saindo.
// Quando chega no frame certo, criamos os 2 projéteis
// juntos, já separados, e depois o inimigo volta sem
// ficar congelado tempo demais.

else if (enemy_state == "attack2")
{
    if (sprite_index != spr_attack2)
    {
        sprite_index = spr_attack2;
        image_index = 0;
    }

    image_speed = 0;
    attack_timer++;


    // =====================================================
    // ANIMAÇÃO MANUAL SEM LOOP
    // =====================================================

    if (image_index < image_number - 1)
    {
        image_index += attack2_anim_speed;

        if (image_index > image_number - 1)
        {
            image_index = image_number - 1;
        }
    }


    var attack2_frame = floor(image_index);


    // =====================================================
    // CRIAR OS 2 CHOQUES
    // =====================================================

    if (!shock_fired_a && attack2_frame >= shock_spawn_frame)
    {
        shock_fired_a = true;
        shock_fired_b = true;


        // Primeiro choque: mais perto do inimigo.
        var s1 = instance_create_layer(
            x + facing * shock_offset_x,
            y + shock_offset_y,
            layer,
            obj_enemy3_shock
        );

        s1.dir = facing;

        // Já começa em um frame mais avançado para não parecer
        // que o projétil "nasceu travado".
        s1.image_index = 1;


        // Segundo choque: nasce mais à frente.
        var s2 = instance_create_layer(
            x + facing * (shock_offset_x + shock_gap),
            y + shock_offset_y,
            layer,
            obj_enemy3_shock
        );

        s2.dir = facing;

        // Começa em outro frame para os dois não ficarem
        // perfeitamente sincronizados.
        s2.image_index = 3;
		
		// =====================================================
		// SOM DO SHOCK
		// =====================================================
		//
		// Toca uma vez só, mesmo criando dois shocks.
		audio_play_sound(snd_enemy3_shock, 1, false);


        // Reinicia o timer para contar só a pausa após disparar.
        attack_timer = 0;
    }


    // =====================================================
    // FINALIZA ATTACK 2
    // =====================================================
    //
    // Depois que os choques nasceram, espera só um pouco
    // e já volta para back_idle.

    if (shock_fired_a && attack_timer >= shock_after_spawn_wait)
    {
        enemy_state = "back_idle";

        sprite_index = spr_back_idle;
        image_index = 0;
        image_speed = 0;

        attack_timer = 0;
    }
}


// =====================================================
// ESTADO: BACK IDLE
// =====================================================
//
// Animação de retorno para idle.

else if (enemy_state == "back_idle")
{
    if (sprite_index != spr_back_idle)
    {
        sprite_index = spr_back_idle;
        image_index = 0;
    }

    image_speed = 0;
    attack_timer++;


    // Anima manualmente sem loop.
    if (image_index < image_number - 1)
    {
        image_index += back_idle_anim_speed;

        if (image_index > image_number - 1)
        {
            image_index = image_number - 1;
        }
    }


    // Volta para idle depois da animação e do tempo mínimo.
    if (image_index >= image_number - 1 && attack_timer >= back_idle_end_time)
    {
        enemy_state = "idle";

        sprite_index = spr_idle;
        image_index = 0;
        image_speed = idle_anim_speed;

        attack_timer = 0;

        attack_cooldown = attack_cooldown_max;
    }
}