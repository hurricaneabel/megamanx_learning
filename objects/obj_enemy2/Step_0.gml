// obj_enemy2 - Step Event

// =====================================================
// MORTE
// =====================================================

if (dead)
{
    if (!death_started)
    {
        death_started = true;

        image_speed = 0;

        instance_create_layer(death_explosion_x, death_explosion_y, layer, obj_enemy2_explosion);
    }


    death_timer++;


    if (death_timer >= death_time)
    {
        instance_destroy();
    }


    exit;
}
// =====================================================
// INICIALIZAÇÃO DO SPAWN DA ABELHA
// =====================================================

if (spawn_start)
{
    sprite_index = spr_enemy2_spawned_roll;

    image_index = 0;

    image_speed = 0;

    spawn_start = false;
}

// =====================================================
// PROTEÇÃO DURANTE SPAWN
// =====================================================

if (instance_exists(head))
{
    if (enemy_state == "spawn_fall" || enemy_state == "spawn_roll" || enemy_state == "transform")
    {
        head.can_be_hit = false;

        head.can_damage_player = false;
    }
    else
    {
        head.can_be_hit = true;

        head.can_damage_player = true;
    }
}

// =====================================================
// SPAWN ROLL
// =====================================================

if (enemy_state == "spawn_roll")
{
    sprite_index = spr_enemy2_spawned_roll;

    image_speed = 0.25;

    x += move_dir * spawn_roll_speed;

    spawn_roll_travel += abs(spawn_roll_speed);


    if (spawn_roll_travel >= spawn_roll_distance)
    {
        enemy_state = "transform";

        image_index = 0;

        image_speed = 0.25;
    }

    exit;
}

// =====================================================
// SPAWN FALL
// =====================================================

if (enemy_state == "spawn_fall")
{
    vsp += grv;

    if (vsp > max_fall_spd)
    {
        vsp = max_fall_spd;
    }


    if (!place_meeting(x, y + vsp, obj_solid))
    {
        y += vsp;
    }
    else
    {
        vsp = 0;

        enemy_state = "spawn_roll";

        image_index = 0;

        image_speed = 0.25;
    }

    exit;
}


// =====================================================
// SPAWN TRANSFORM
// =====================================================

if (enemy_state == "transform")
{
    sprite_index = spr_enemy2_spawned_transform;

    image_speed = 0.2;


    if (image_index >= image_number - 1)
    {
        enemy_state = "walk";

        sprite_index = spr_enemy2_run;

        image_index = 0;

        image_speed = 0.25;
    }

    exit;
}



// =====================================================
// 1. GRAVIDADE
// =====================================================

vsp += grv;

if (vsp > max_fall_spd)
{
    vsp = max_fall_spd;
}


// =====================================================
// 2. MOVIMENTO HORIZONTAL
// =====================================================

hsp = move_dir * move_spd;


// =====================================================
// 3. COLISÃO HORIZONTAL
// =====================================================

if (!place_meeting(x + hsp, y, obj_solid))
{
    x += hsp;
}
else
{
    move_dir *= -1;

    image_xscale *= -1;
}


// =====================================================
// 4. COLISÃO VERTICAL
// =====================================================

var move_steps = max(1, ceil(abs(vsp)));

var step_y = vsp / move_steps;


repeat(move_steps)
{
    if (!place_meeting(x, y + step_y, obj_solid))
    {
        y += step_y;
    }
    else
    {
        vsp = 0;
        break;
    }
}


// =====================================================
// 5. VERIFICAR CHÃO
// =====================================================

on_ground = place_meeting(
    x,
    y + 1,
    obj_solid
);


// =====================================================
// 6. DETECTAR BURACO
// =====================================================

var check_x = x + move_dir * floor_check_distance;


var floor_ahead = place_meeting(
    check_x,
    y + 4,
    obj_solid
);


if (!floor_ahead && on_ground)
{
    move_dir *= -1;

    image_xscale *= -1;
}


// =====================================================
// 7. ANIMAÇÃO
// =====================================================

if (on_ground)
{
    sprite_index = spr_enemy2_run;

    image_speed = 0.25;
}


// =====================================================
// 8. PISCADA
// =====================================================

if (!blink_active)
{
    blink_timer--;

    if (blink_timer <= 0)
    {
        blink_active = true;

        blink.visible = true;

        blink_duration = 5;
    }
}
else
{
    blink_duration--;

    if (blink_duration <= 0)
    {
        blink_active = false;

        blink.visible = false;

        blink_timer = irandom_range(120,240);
    }
}


// =====================================================
// 9. CABEÇA
// =====================================================

// Garante que a cabeça exista.

if (!instance_exists(head))
{
    head = instance_create_layer(
        x,
        y,
        layer,
        obj_enemy2_head
    );

    head.owner = id;
}


// =====================================================
// DEBUG FRAME
// =====================================================

if (freeze_frame)
{
    image_speed = 0;
    image_index = debug_frame;
}