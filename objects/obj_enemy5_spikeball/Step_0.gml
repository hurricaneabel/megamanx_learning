// obj_enemy5_spikeball - Step Event
// Massa do enemy5: cai, quebra chão, pode atravessar o chão quebrado,
// pode voltar para o inimigo, ou pode cair solta se o enemy5 for atingido.


// =====================================================
// FLASH / HIT
// =====================================================

if (hit_flash_timer > 0)
{
    hit_flash_timer--;
}


// =====================================================
// SE A MASSA FOR DESTRUÍDA POR TIRO
// =====================================================
//
// Se o tiro acertar a massa, ela explode e destrói o enemy5 também.

if (hp <= 0)
{
    var fx_dead = instance_create_layer(x, y, layer, obj_X_projectile_hit);
    fx_dead.sprite_index = death_explosion_sprite;
    fx_dead.image_index = 0;
    fx_dead.image_speed = 0.35;
    fx_dead.hit_sound = death_sound;

	if (owner != noone && instance_exists(owner))
	{
	    // A massa foi destruída, então o enemy5 não deve
	    // soltar outra massa ao morrer.
	    if (variable_instance_exists(owner, "skip_death_mass_drop"))
	    {
	        owner.skip_death_mass_drop = true;
	    }

	    owner.hp = 0;

	    if (variable_instance_exists(owner, "dead_now"))
	    {
	        owner.dead_now = true;
	    }
	}

    instance_destroy();
    exit;
}


// =====================================================
// SEGURANÇA: SE O DONO SUMIU
// =====================================================
//
// Se a massa não estiver em drop_mode, ela depende do enemy5.
// Se estiver em drop_mode, ela pode continuar caindo mesmo sem voltar.

if (!drop_mode)
{
    if (owner == noone || !instance_exists(owner))
    {
        instance_destroy();
        exit;
    }
}


// =====================================================
// ESTADO: CAINDO
// =====================================================

if (spike_state == "fall")
{
    vsp += grv;

    if (vsp > max_fall_spd)
    {
        vsp = max_fall_spd;
    }


    // =====================================================
    // MOVIMENTO EM PEQUENOS PASSOS
    // =====================================================
    //
    // Isso evita a massa atravessar o chão sem detectar.

    var move_steps = ceil(abs(vsp));

    if (move_steps < 1)
    {
        move_steps = 1;
    }

    var step_y = vsp / move_steps;

    repeat (move_steps)
    {
	// =================================================
	// 1. CHECAR CHÃO QUEBRÁVEL PELO CENTRO DA MASSA
	// =================================================
	//
	// Em vez de usar a máscara inteira da massa,
	// usamos uma área pequena embaixo dela.
	// Isso evita quebrar plataforma do lado.

	var impact_x = round((bbox_left + bbox_right) * 0.5);
	var impact_y = round(bbox_bottom + step_y + impact_extra_y);

	var floor_hit = collision_rectangle(
	    impact_x - impact_half_w,
	    impact_y - 1,
	    impact_x + impact_half_w,
	    impact_y + 1,
	    obj_breakable_floor,
	    true,
	    true
	);

	if (floor_hit != noone)
	{
	    y += step_y;

	    vsp = 0;

	    // =================================================
	    // DANO ALEATÓRIO NO CHÃO
	    // =================================================

	    var hit_floor_damage = floor_damage;

	    if (random_floor_damage)
	    {
	        hit_floor_damage = choose(1, 1, 2, 2, 3);
	    }

			floor_hit.break_level += hit_floor_damage;
			floor_hit.break_level = min(
	        floor_hit.break_level,
	        floor_hit.break_level_max
	    );
		
		// =================================================
		// PARTÍCULAS DE CHÃO QUEBRADO
		// =================================================
		//
		// Usamos 3 tamanhos:
		// pequeno, médio e grande.
		// Quanto maior o dano, mais pedaços aparecem.

		var small_count = 4;
		var medium_count = 2;
		var big_count = 1;

		if (hit_floor_damage == 2)
		{
		    small_count = 6;
		    medium_count = 3;
		    big_count = 1;
		}
		else if (hit_floor_damage >= 3)
		{
		    small_count = 8;
		    medium_count = 4;
		    big_count = 2;
		}


		// =================================================
		// PEDAÇOS PEQUENOS
		// =================================================

		repeat (small_count)
		{
		    var debris_s = instance_create_layer(
		        impact_x + irandom_range(-10, 10),
		        impact_y - 4,
		        layer,
		        obj_floor_debris
		    );

		    debris_s.sprite_index = spr_floor_debris_small;

		    debris_s.hsp = random_range(-2.2, 2.2);
		    debris_s.vsp = random_range(-3.8, -1.6);

		    debris_s.rot_spd = random_range(-12, 12);
		    debris_s.life = irandom_range(25, 40);
		    debris_s.life_max = debris_s.life;
		}


		// =================================================
		// PEDAÇOS MÉDIOS
		// =================================================

		repeat (medium_count)
		{
		    var debris_m = instance_create_layer(
		        impact_x + irandom_range(-8, 8),
		        impact_y - 3,
		        layer,
		        obj_floor_debris
		    );

		    debris_m.sprite_index = spr_floor_debris_medium;

		    debris_m.hsp = random_range(-1.7, 1.7);
		    debris_m.vsp = random_range(-3.2, -1.4);

		    debris_m.rot_spd = random_range(-8, 8);
		    debris_m.life = irandom_range(30, 48);
		    debris_m.life_max = debris_m.life;
		}


		// =================================================
		// PEDAÇOS GRANDES
		// =================================================

		repeat (big_count)
		{
		    var debris_b = instance_create_layer(
		        impact_x + irandom_range(-5, 5),
		        impact_y - 2,
		        layer,
		        obj_floor_debris
		    );

		    debris_b.sprite_index = spr_floor_debris_big;

		    debris_b.hsp = random_range(-1.1, 1.1);
		    debris_b.vsp = random_range(-2.8, -1.2);

		    debris_b.rot_spd = random_range(-5, 5);
		    debris_b.life = irandom_range(36, 55);
		    debris_b.life_max = debris_b.life;
		}

			show_debug_message(
	        "MASSA QUEBROU CHÃO | dano = "
	        + string(hit_floor_damage)
	        + " | nível = "
	        + string(floor_hit.break_level)
	    );

	    // =================================================
	    // SE QUEBROU TOTALMENTE, ATRAVESSA O CHÃO
	    // =================================================

	    if (floor_hit.break_level >= floor_hit.break_level_max)
	    {
	        vsp = pierce_fall_spd;
	        pierce_timer = pierce_timer_max;

	        spike_state = "pierce";
	        exit;
	    }

	    // =================================================
	    // SE NÃO QUEBROU TOTALMENTE, PARA NO IMPACTO
	    // =================================================

	    if (drop_mode)
	    {
	        spike_state = "drop_impact";
	        impact_timer = impact_timer_max;
	    }
	    else
	    {
	        spike_state = "impact";
	        impact_timer = impact_timer_max;
	    }

	    exit;
	}


		// =================================================
		// 2. CHECAR CHÃO NORMAL PELO CENTRO DA MASSA
		// =================================================
		//
		// Assim, se a massa bater no canto de uma plataforma sólida,
		// ela não quebra uma plataforma quebrável do lado.

			var solid_hit = collision_rectangle(
		    impact_x - impact_half_w,
		    impact_y - 1,
		    impact_x + impact_half_w,
		    impact_y + 1,
		    obj_solid,
		    true,
		    true
		);

		if (solid_hit != noone)
		{
		    y += step_y;

		    vsp = 0;

		    if (drop_mode)
		    {
				spike_state = "drop_impact";
		        impact_timer = impact_timer_max;
		    }
		    else
		    {
		        spike_state = "impact";
		        impact_timer = impact_timer_max;
		    }

		    exit;
		}


        // =================================================
        // 3. MOVER
        // =================================================

        y += step_y;
    }


    // =====================================================
    // SEGURANÇA: SE A MASSA FOI LONGE DEMAIS
    // =====================================================
    //
    // Se por algum motivo ela não bater em nada,
    // ela volta ou explode dependendo do modo.

    if (owner != noone && instance_exists(owner))
    {
        if (y > owner.y + 260)
        {
            vsp = 0;

            if (drop_mode)
            {
                spike_state = "drop_impact";
                impact_timer = impact_timer_max;
            }
            else
            {
                spike_state = "retract";
            }
        }
    }
    else
    {
        if (drop_mode && y > room_height + 64)
        {
            instance_destroy();
            exit;
        }
    }
}


// =====================================================
// ESTADO: IMPACTO NORMAL
// =====================================================
//
// A massa bateu, esperou um pouco, depois volta para o enemy5.

else if (spike_state == "impact")
{
    impact_timer--;

    if (impact_timer <= 0)
    {
        spike_state = "retract";
    }
}


// =====================================================
// ESTADO: ATRAVESSANDO CHÃO QUEBRADO
// =====================================================
//
// Se a pancada quebrou totalmente a plataforma,
// a massa continua descendo um pouco para dar sensação de peso.

else if (spike_state == "pierce")
{
    y += pierce_fall_spd;

    pierce_timer--;

    if (pierce_timer <= 0)
    {
        if (drop_mode)
        {
            spike_state = "drop_impact";
            impact_timer = impact_timer_max;
        }
        else
        {
            spike_state = "retract";
        }
    }
}


// =====================================================
// ESTADO: IMPACTO QUANDO A MASSA FOI DERRUBADA
// =====================================================
//
// Quando a massa cai solta, ela não volta para o enemy5.
// Ela explode/some depois do impacto.

else if (spike_state == "drop_impact")
{
    impact_timer--;

    if (impact_timer <= 0)
    {
        var fx_drop = instance_create_layer(x, y, layer, obj_X_projectile_hit);
        fx_drop.sprite_index = spr_explosion_damage1;
        fx_drop.image_index = 0;
        fx_drop.image_speed = 0.35;
        fx_drop.hit_sound = snd_explosion1;

        instance_destroy();
        exit;
    }
}


// =====================================================
// ESTADO: RETRAIR
// =====================================================
//
// A massa volta para o enemy5.

else if (spike_state == "retract")
{
    if (owner == noone || !instance_exists(owner))
    {
        instance_destroy();
        exit;
    }

    var target_x = owner.x + return_offset_x;
    var target_y = owner.base_y + owner.mass_pull_amount + return_offset_y;

    var dist_to_owner = point_distance(x, y, target_x, target_y);

    if (dist_to_owner <= retract_spd)
    {
        owner.enemy5_mass_returned = true;

        instance_destroy();
        exit;
    }

    var dir_to_owner = point_direction(x, y, target_x, target_y);

    x += lengthdir_x(retract_spd, dir_to_owner);
    y += lengthdir_y(retract_spd, dir_to_owner);
}