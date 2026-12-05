// obj_enemy1 - Step Event
// Inimigo simples:
// - anda normalmente
// - 2 tiros normais fazem ele cair e explodir
// - tiro carregado / dano alto faz explodir direto
// - enquanto está morrendo, não causa dano no player


// =====================================================
// TIMER DE FLASH
// =====================================================

if (hit_flash_timer > 0)
{
    hit_flash_timer--;
}


// =====================================================
// SE HP ZEROU, DECIDE COMO MORRER
// =====================================================

if (enemy_state == "idle" && hp <= 0)
{
    // Já está morrendo, então não toma mais tiro
    // e não causa mais dano no player.
    can_be_hit = false;
    can_damage_player = false;


    // =====================================================
    // DANO ALTO: EXPLODE DIRETO
    // =====================================================

    if (last_damage >= high_damage_threshold)
    {
        var fx_high = instance_create_layer(
            x + death_explosion_offset_x,
            y + death_explosion_offset_y,
            layer,
            obj_X_projectile_hit
        );

        fx_high.sprite_index = death_explosion_sprite;
        fx_high.image_index = 0;
        fx_high.image_speed = 0.35;

		// Som da explosão do enemy1.
		audio_play_sound(death_sound, 1, false);

        instance_destroy();
        exit;
    }


    // =====================================================
    // DANO BAIXO: CAI E EXPLODE DEPOIS
    // =====================================================

    enemy_state = "destroy";

    sprite_index = spr_destroy;
    image_index = 0;
    image_speed = 0.25;

    // Continua indo um pouco para frente, parecido com o original.
    death_hsp = move_dir * death_hsp_spd;

    // Pequeno impulso para dar sensação de queda.
    vsp = -0.4;

    // Mantém a máscara do inimigo vivo para reconhecer o chão.
    mask_index = spr_idle;

    destroy_fall_timer = destroy_fall_timer_max;
}


// =====================================================
// ESTADO NORMAL: ANDANDO
// =====================================================

if (enemy_state == "idle")
{
    sprite_index = spr_idle;
    image_speed = 0.15;

    // Direção visual.
    // Se ele ficar virado errado, troque para: image_xscale = -move_dir;
    image_xscale = move_dir;


    // =====================================================
    // GRAVIDADE
    // =====================================================

    vsp += grv;

    if (vsp > max_fall_spd)
    {
        vsp = max_fall_spd;
    }


    // =====================================================
    // COLISÃO VERTICAL
    // =====================================================

    if (place_meeting(x, y + vsp, obj_solid))
    {
        while (!place_meeting(x, y + sign(vsp), obj_solid))
        {
            y += sign(vsp);
        }

        vsp = 0;
    }
    else
    {
        y += vsp;
    }


    // =====================================================
    // VIRAR SE TIVER PAREDE OU BURACO
    // =====================================================

    var check_x = x + move_dir * 14;
    var check_y = bbox_bottom + 2;

    var tem_chao_na_frente = position_meeting(check_x, check_y, obj_solid);
    var tem_parede_na_frente = place_meeting(x + move_dir * 8, y, obj_solid);

    if (!tem_chao_na_frente || tem_parede_na_frente)
    {
        move_dir *= -1;
    }


    // =====================================================
    // MOVIMENTO HORIZONTAL
    // =====================================================

    hsp = move_dir * move_spd;

    if (!place_meeting(x + hsp, y, obj_solid))
    {
        x += hsp;
    }
    else
    {
        move_dir *= -1;
    }
}


// =====================================================
// ESTADO DESTRUIÇÃO: CAI, DESLIZA E EXPLODE
// =====================================================

else if (enemy_state == "destroy")
{
    // Enquanto está morrendo, ele não machuca o X
    // e também não recebe mais tiros.
    can_damage_player = true;
    can_be_hit = false;


    // Garante que continua usando o sprite de destruição.
    if (sprite_index != spr_destroy)
    {
        sprite_index = spr_destroy;
        image_index = 0;
    }

    image_speed = 0.25;


    // =====================================================
    // MOVIMENTO HORIZONTAL DA MORTE
    // =====================================================
    //
    // Ele segue um pouco para frente e vai perdendo velocidade.

    if (abs(death_hsp) > 0)
    {
        if (!place_meeting(x + death_hsp, y, obj_solid))
        {
            x += death_hsp;
        }

        if (abs(death_hsp) <= death_decel)
        {
            death_hsp = 0;
        }
        else
        {
            death_hsp -= sign(death_hsp) * death_decel;
        }
    }


    // =====================================================
    // GRAVIDADE
    // =====================================================

    vsp += grv;

    if (vsp > max_fall_spd)
    {
        vsp = max_fall_spd;
    }


    // =====================================================
    // COLISÃO VERTICAL
    // =====================================================

    if (place_meeting(x, y + vsp, obj_solid))
    {
        while (!place_meeting(x, y + sign(vsp), obj_solid))
        {
            y += sign(vsp);
        }

        vsp = 0;
    }
    else
    {
        y += vsp;
    }


    // =====================================================
    // TIMER DA MORTE
    // =====================================================

    if (destroy_fall_timer > 0)
    {
        destroy_fall_timer--;
    }


    // =====================================================
    // TERMINOU A ANIMAÇÃO DE DESTRUIÇÃO
    // =====================================================
    //
    // Quando a animação termina, cria a explosão e remove o inimigo.

    if (image_index >= image_number - 1 && destroy_fall_timer <= 0)
    {
        var fx_low = instance_create_layer(
            x + death_explosion_offset_x,
            y + death_explosion_offset_y,
            layer,
            obj_X_projectile_hit
        );

        fx_low.sprite_index = death_explosion_sprite;
        fx_low.image_index = 0;
        fx_low.image_speed = 0.35;
		
		// Som da explosão do enemy1.
		audio_play_sound(death_sound, 1, false);

        instance_destroy();
        exit;
    }
}