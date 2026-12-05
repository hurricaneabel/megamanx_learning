// obj_enemy5 - Step Event


// =====================================================
// FLASH
// =====================================================

if (hit_flash_timer > 0)
{
    hit_flash_timer--;
}


// =====================================================
// MORTE
// =====================================================

if (hp <= 0)
{
    // =====================================================
    // SORTEAR SE VAI SOLTAR A MASSA
    // =====================================================

    var drop_mass_now = false;

    if (!skip_death_mass_drop)
    {
        if (random(1) < death_drop_mass_chance)
        {
            drop_mass_now = true;
        }
    }


    // =====================================================
    // MASSA AO MORRER
    // =====================================================

    if (drop_mass_now)
    {
        // Se já existe uma massa, usamos ela.
        if (mass != noone && instance_exists(mass))
        {
            mass.drop_mode = true;
            mass.owner = noone;
            mass.spike_state = "fall";

            // Garante que ela continue caindo.
            if (variable_instance_exists(mass, "vsp"))
            {
                if (mass.vsp < 0)
                {
                    mass.vsp = 0;
                }
            }
        }
        else
        {
            // Se não existe massa, criamos uma nova caindo do enemy5.
            var dropped_mass = instance_create_layer(
                x + mass_offset_x,
                y + mass_offset_y,
                layer,
                obj_enemy5_spikeball
            );

            dropped_mass.owner = noone;
            dropped_mass.drop_mode = true;
            dropped_mass.spike_state = "fall";

            dropped_mass.vsp = 0;
            dropped_mass.random_floor_damage = true;
        }
    }
    else
    {
        // Se não caiu no sorteio, remove a massa normal se existir.
        if (mass != noone && instance_exists(mass))
        {
            instance_destroy(mass);
        }
    }


    // =====================================================
    // EXPLOSÃO DO ENEMY5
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
    fx.hit_sound = death_sound;


    instance_destroy();
    exit;
}


// =====================================================
// SE TOMAR TIRO DURANTE O ATAQUE, MORRE
// =====================================================
//
// A morte em si é controlada pelo bloco MORTE.
// Lá dentro será sorteado se a massa cai ou não.

if (was_hit)
{
    was_hit = false;

    if (drop_mass_on_body_hit)
    {
        if (enemy_state == "release" || enemy_state == "during_atk")
        {
            hp = 0;
        }
    }
}

// =====================================================
// ATIVAÇÃO POR PROXIMIDADE
// =====================================================
//
// Se o player estiver longe, o enemy5 não inicia ataque.
// Mas se ele já soltou a massa, deixamos terminar o ciclo
// para não bugar a massa no ar.

var player = instance_find(obj_X, 0);

var player_near = false;

if (player != noone)
{
    if (abs(player.x - x) <= activation_dist_x &&
        abs(player.y - y) <= activation_dist_y)
    {
        player_near = true;
    }
}


// =====================================================
// VERIFICAR SE JÁ ESTÁ NO MEIO DE UM ATAQUE
// =====================================================

var mass_is_out = false;

if (mass != noone && instance_exists(mass))
{
    mass_is_out = true;
}

var attack_in_progress = false;

if (enemy_state == "release" ||
    enemy_state == "during_atk" ||
    enemy_state == "return_idle" ||
    mass_is_out)
{
    attack_in_progress = true;
}


// =====================================================
// PLAYER LONGE: NÃO COMEÇA CICLO
// =====================================================

if (!player_near && !attack_in_progress)
{
    enemy_state = "idle";
    state_timer = 0;

    mass_spawned = false;
    enemy5_mass_returned = false;

    if (sprite_index != spr_idle)
    {
        sprite_index = spr_idle;
        image_index = 0;
    }

    image_speed = 0.16;

    // Fica parado na posição base.
    x = base_x;
    y = base_y;

    exit;
}


// =====================================================
// PUXÃO CONTÍNUO DA MASSA
// =====================================================
//
// A massa puxa o enemy5 para baixo, mas com limite.
// Isso evita bug quando aumentamos o puxão.

mass_pull_target = 0;

if (mass != noone && instance_exists(mass))
{
    var mass_extension = mass.y - mass_pull_start_y;

    if (mass_extension > 0)
    {
        mass_pull_target = clamp(
            mass_extension * mass_pull_ratio,
            0,
            mass_pull_max
        );
    }

    // Quando a massa bate no chão, força um puxão mais forte,
    // igual no original.
    if (variable_instance_exists(mass, "spike_state"))
    {
        if (mass.spike_state == "impact")
        {
            mass_pull_target = mass_pull_max;
        }
    }
}


// Desce mais rápido, sobe mais devagar.
var pull_smooth = mass_pull_up_smooth;

if (mass_pull_target > mass_pull_amount)
{
    pull_smooth = mass_pull_down_smooth;
}

mass_pull_amount = lerp(
    mass_pull_amount,
    mass_pull_target,
    pull_smooth
);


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

    image_speed = 0.16;

    x = base_x;
    y = base_y;

    state_timer++;

    if (state_timer >= idle_time)
    {
        state_timer = 0;

        // Escolhe um novo ponto aleatório para se posicionar.
        move_target_x = start_x + irandom_range(-move_range, move_range);
        move_target_y = start_y + irandom_range(-move_y_range, move_y_range);

        enemy_state = "move";
    }
}


// =====================================================
// ESTADO: MOVE
// =====================================================

else if (enemy_state == "move")
{
    if (sprite_index != spr_move)
    {
        sprite_index = spr_move;
        image_index = 0;
    }

    image_speed = 0.16;


    // =====================================================
    // MOVER ATÉ O ALVO
    // =====================================================

    var dx = move_target_x - base_x;
    var dy = move_target_y - base_y;

    if (abs(dx) <= move_spd)
    {
        base_x = move_target_x;
    }
    else
    {
        base_x += sign(dx) * move_spd;
    }

    if (abs(dy) <= move_y_spd)
    {
        base_y = move_target_y;
    }
    else
    {
        base_y += sign(dy) * move_y_spd;
    }

    x = base_x;
    y = base_y;


    // =====================================================
    // VIRAR SPRITE
    // =====================================================

    if (dx != 0)
    {
        // Mantive invertido porque você comentou que assim ficou certo.
        image_xscale = -sign(dx);
    }


    // =====================================================
    // CHEGOU NO ALVO
    // =====================================================

    if (point_distance(base_x, base_y, move_target_x, move_target_y) <= move_target_dist)
    {
        state_timer = 0;

        base_x = move_target_x;
        base_y = move_target_y;

        enemy_state = "preatk1";
    }
}


// =====================================================
// ESTADO: PRE-ATAQUE 1 / CALIBRAÇÃO
// =====================================================

else if (enemy_state == "preatk1")
{
    if (sprite_index != spr_preatk1)
    {
        sprite_index = spr_preatk1;
        image_index = 0;
    }

    image_speed = 0.18;

    tremble_timer--;

    if (tremble_timer <= 0)
    {
        tremble_timer = tremble_timer_max;

        tremble_x = irandom_range(-tremble_amount, tremble_amount);
        tremble_y = choose(0, 0, 0, -1, 1);
    }

    x = base_x + tremble_x;
    y = base_y + tremble_y;

    state_timer++;

    if (state_timer >= preatk1_time)
    {
        state_timer = 0;

        x = base_x;
        y = base_y;

        enemy_state = "preatk2";
    }
}


// =====================================================
// ESTADO: PRE-ATAQUE 2 / FUMACINHA
// =====================================================

else if (enemy_state == "preatk2")
{
    if (sprite_index != spr_preatk2)
    {
        sprite_index = spr_preatk2;
        image_index = 0;
    }

    image_speed = 0.18;

    tremble_timer--;

    if (tremble_timer <= 0)
    {
        tremble_timer = tremble_timer_max;

        tremble_x = irandom_range(-1, 1);
        tremble_y = 0;
    }

    x = base_x + tremble_x;
    y = base_y + tremble_y;

    state_timer++;

    if (state_timer >= preatk2_time)
    {
        state_timer = 0;

        x = base_x;
        y = base_y;

        enemy_state = "release";

        mass_spawned = false;
        enemy5_mass_returned = false;

        sprite_index = spr_atk;
        image_index = 0;
        image_speed = 0.25;
    }
}


// =====================================================
// ESTADO: SOLTANDO A MASSA
// =====================================================
//
// O sprite spr_enemy5_atk já mostra a massa descendo.
// Por isso o objeto real da massa só nasce quando essa
// animação termina.

else if (enemy_state == "release")
{
    if (sprite_index != spr_atk)
    {
        sprite_index = spr_atk;
        image_index = 0;
    }

    image_speed = 0.25;

    x = base_x;
    y = base_y;

    // Quando a animação de ataque terminar,
    // criamos a massa como objeto separado.
    if (image_index >= image_number - 1)
    {
        image_index = image_number - 1;

        if (!mass_spawned)
        {
            mass_spawned = true;
            enemy5_mass_returned = false;

            // Troca imediatamente para o corpo sem a massa.
            sprite_index = spr_during_atk;
            image_index = 0;
            image_speed = 0.20;

            mass = instance_create_layer(
                x + mass_offset_x,
                y + mass_offset_y,
                layer,
                obj_enemy5_spikeball
            );

            mass.owner = id;
            mass_pull_start_y = mass.y;

            if (force_drop_mass)
            {
                mass.drop_mode = true;
                force_drop_mass = false;

                enemy5_mass_returned = true;
                enemy_state = "return_idle";
                state_timer = 0;
            }
            else
            {
                enemy_state = "during_atk";
                state_timer = 0;
            }
        }
    }
}


// =====================================================
// ESTADO: MASSA FORA
// =====================================================

else if (enemy_state == "during_atk")
{
    if (sprite_index != spr_during_atk)
    {
        sprite_index = spr_during_atk;
        image_index = 0;
    }

    image_speed = 0.20;

    // O corpo do enemy5 abaixa junto com o peso da massa.
    x = base_x;
    y = base_y + mass_pull_amount;

    // Se a massa voltou, começa retorno para idle.
    if (enemy5_mass_returned)
    {
        enemy_state = "return_idle";
        state_timer = 0;
        mass = noone;
    }

    // Segurança:
    // se por algum motivo a massa sumiu, volta mesmo assim.
    if (mass != noone && !instance_exists(mass))
    {
        enemy5_mass_returned = true;
        mass = noone;

        enemy_state = "return_idle";
        state_timer = 0;
    }
}


// =====================================================
// ESTADO: VOLTANDO PARA IDLE
// =====================================================

else if (enemy_state == "return_idle")
{
    if (sprite_index != spr_idle)
    {
        sprite_index = spr_idle;
        image_index = 0;
    }

    image_speed = 0.16;

    // O puxão volta para zero aos poucos.
    mass_pull_amount = lerp(mass_pull_amount, 0, 0.12);

    // Volta suavemente para a posição base.
    x = lerp(x, base_x, 0.08);
    y = lerp(y, base_y, 0.08);

    if (abs(y - base_y) < 0.5 && abs(mass_pull_amount) < 0.5)
    {
        y = base_y;
        mass_pull_amount = 0;

        state_timer = 0;
        enemy_state = "idle";
    }
}