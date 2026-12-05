// obj_enemy6 - Step Event


// =====================================================
// 1. TIMER VISUAL DE DANO
// =====================================================

if (hit_flash_timer > 0)
{
    hit_flash_timer--;
}


// =====================================================
// 2. LOCALIZAR O PLAYER
// =====================================================

var player = instance_find(obj_X, 0);


// =====================================================
// 3. ESTADO: ESPERANDO
// =====================================================

if (enemy_state == "waiting")
{
    y = entry_y;


    if (player != noone && player.x >= combat_x - activation_distance)
    {
        enemy_state = "entering";


        // Começar a hélice.

        if (instance_exists(propeller))
        {
            propeller.image_speed = 0.55;
        }


        // Configurar a trava da arena.

        camera_controller = instance_find(obj_camera, 0);


        if (camera_controller != noone)
        {
            var current_camera_x = camera_get_view_x(camera_controller.cam);

            var desired_lock_x = combat_x - camera_controller.cam_w * arena_enemy_screen_x;

            var maximum_lock_x = max(0, room_width - camera_controller.cam_w);


            camera_controller.arena_lock_x = clamp(max(current_camera_x, desired_lock_x), current_camera_x, maximum_lock_x);

            camera_controller.arena_lock_reached = false;

            camera_controller.arena_limits_ready = false;

            camera_controller.arena_lock_active = true;

            camera_controller.arena_lock_owner = id;


            arena_locked = true;
        }
    }
}


// =====================================================
// 4. ESTADO: ENTRANDO PELA DIREITA
// =====================================================

else if (enemy_state == "entering")
{
    y = entry_y;


    var difference_x = combat_x - x;


    if (abs(difference_x) <= enter_spd_x)
    {
        x = combat_x;


        enemy_state = "combat";


        can_be_hit = true;

        can_damage_player = true;


        battle_base_y = entry_y;

        move_target_x = combat_x;

        hover_timer = 0;

        last_hp = hp;


        // Ativar metralhadora.

        gun_enabled = true;

        gun_timer = gun_first_shot_delay;


        // Preparar ataques especiais.

        special_attack_timer = special_attack_interval;

        special_attack_state = "none";

        special_attack_busy = false;
    }
    else
    {
        x += sign(difference_x) * enter_spd_x;
    }
}


// =====================================================
// 5. ESTADO: COMBATE
// =====================================================

else if (enemy_state == "combat")
{


    // =================================================
    // AVANÇAR AO RECEBER DANO
    // =================================================

    if (hp < last_hp && player != noone)
    {
        var player_direction = sign(player.x - x);


        if (player_direction == 0)
        {
            player_direction = -1;
        }


        move_target_x += player_direction * hit_advance;


        move_target_x = clamp(move_target_x, combat_left_limit, combat_right_limit);
    }



    // =================================================
    // MOVIMENTO HORIZONTAL
    // =================================================

    var difference_move_x = move_target_x - x;


    if (abs(difference_move_x) <= hit_move_spd)
    {
        x = move_target_x;
    }
    else
    {
        x += sign(difference_move_x) * hit_move_spd;
    }



    // =================================================
    // SUBIDA ORGÂNICA
    // =================================================

    var rise_distance = battle_base_y - combat_y;


    if (rise_distance > 0)
    {
        var rise_step = clamp(rise_distance * battle_rise_factor, battle_rise_min_spd, battle_rise_max_spd);


        battle_base_y -= rise_step;


        if (battle_base_y < combat_y)
        {
            battle_base_y = combat_y;
        }
    }
    else
    {
        battle_base_y = combat_y;
    }



    // =================================================
    // FLUTUAÇÃO
    // =================================================

    hover_timer += hover_speed;

    y = battle_base_y + sin(hover_timer) * hover_amount;



    // =================================================
    // ATAQUE ESPECIAL
    // =================================================

    if (!special_attack_busy)
    {
        special_attack_timer--;


        if (special_attack_timer <= 0)
        {
            special_attack_timer = special_attack_interval;


            var attack_choice = irandom(1);


            if (attack_choice == 0)
            {
                special_attack_state = "spawn_enemy2";
            }
            else
            {
                special_attack_state = "missile_attack";
            }


            special_attack_busy = true;
        }
    }



    // =================================================
    // EXECUTAR ATAQUE ESPECIAL
    // =================================================

    if (special_attack_state == "spawn_enemy2")
    {
        var enemy2_spawn = instance_create_layer(x + enemy2_spawn_offset_x, y + enemy2_spawn_offset_y, layer, obj_enemy2);


        enemy2_spawn.spawned_by_bee = true;
		enemy2_spawn.spawn_start = true;
        enemy2_spawn.enemy_state = "spawn_fall";
        enemy2_spawn.image_speed = 0;


        special_attack_state = "none";

        special_attack_busy = false;
    }


    else if (special_attack_state == "missile_attack")
    {
        // Ataque do míssil será implementado aqui.


        special_attack_state = "none";

        special_attack_busy = false;
    }



    // =================================================
    // METRALHADORA
    // =================================================

    if (gun_enabled)
    {
        var gun_muzzle_x = x + gun_muzzle_offset_x;

        var gun_muzzle_y = y + gun_muzzle_offset_y;


        var impact_x = gun_muzzle_x;

        var impact_y = gun_muzzle_y;


        var last_free_x = gun_muzzle_x;

        var last_free_y = gun_muzzle_y;


        var ground_found = false;



        // Procurar o chão.

        for (var ray_distance = gun_spawn_forward; ray_distance <= gun_ground_search; ray_distance += 1)
        {
            var ray_x = gun_muzzle_x + lengthdir_x(ray_distance, gun_shoot_angle);

            var ray_y = gun_muzzle_y + lengthdir_y(ray_distance, gun_shoot_angle);



            var solid_hit = collision_point(ray_x, ray_y, obj_solid, false, true);

            var breakable_hit = collision_point(ray_x, ray_y, obj_breakable_floor, false, true);



            if (solid_hit != noone || breakable_hit != noone)
            {
                impact_x = last_free_x;

                impact_y = last_free_y;

                ground_found = true;

                break;
            }


            last_free_x = ray_x;

            last_free_y = ray_y;
        }



        gun_timer--;


        if (gun_timer <= 0)
        {
            gun_timer = gun_fire_interval;


            if (ground_found)
            {
                var bullet_spawn_x = gun_muzzle_x + lengthdir_x(gun_spawn_forward, gun_shoot_angle);

                var bullet_spawn_y = gun_muzzle_y + lengthdir_y(gun_spawn_forward, gun_shoot_angle);



                var shot_marker = instance_create_layer(impact_x, impact_y, layer, obj_enemy6_gun_marker);


                shot_marker.depth = depth - 2;



                var bullet = instance_create_layer(bullet_spawn_x, bullet_spawn_y, layer, obj_enemy6_gun_bullet);


                bullet.hsp = lengthdir_x(gun_bullet_spd, gun_shoot_angle);

                bullet.vsp = lengthdir_y(gun_bullet_spd, gun_shoot_angle);

                bullet.damage = gun_damage;

                bullet.image_angle = gun_shoot_angle + gun_bullet_image_angle;

                bullet.target_x = impact_x;

                bullet.target_y = impact_y;

                bullet.marker = shot_marker;
            }
        }
    }
}


// =====================================================
// 6. DERROTA PROVISÓRIA
// =====================================================

if (hp <= 0 && enemy_state != "defeated")
{
    hp = 0;


    can_be_hit = false;

    can_damage_player = false;


    enemy_state = "defeated";

    move_target_x = x;


    gun_enabled = false;


    if (arena_locked && instance_exists(camera_controller))
    {
        if (camera_controller.arena_lock_owner == id)
        {
            camera_controller.arena_lock_active = false;

            camera_controller.arena_lock_reached = false;

            camera_controller.arena_limits_ready = false;

            camera_controller.arena_lock_owner = noone;
        }
    }


    arena_locked = false;
}


// =====================================================
// 7. GUARDAR A VIDA ATUAL
// =====================================================

last_hp = hp;


// =====================================================
// 8. SEGURANÇA DA HÉLICE
// =====================================================

if (enemy_state != "defeated" && !instance_exists(propeller))
{
    propeller = instance_create_layer(x, y, layer, obj_enemy6_propeller);


    propeller.owner = id;

    propeller.depth = depth - 1;


    if (enemy_state == "waiting")
    {
        propeller.image_speed = 1;
    }
    else
    {
        propeller.image_speed = 0.55;
    }
}